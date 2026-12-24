#!/usr/bin/env python3
"""so_tools.py -- storeonly's checks on an emitted kernel Verilog (bdc/emit.py --no-top --host-mem output).

  post MODE KERNEL_V   rtl_bench_so.sh's RTL_POST_EMIT hook: apply mutant MODE (none | end | order) to KERNEL_V in place,
                       then write the monitor build/gen/so_mon.v beside it (RTL_EXTRA_V=build/gen/so_mon.v).
  chain KERNEL_V       the structural check: for every store station on a store-only controller, the request path from
                       the station's completion (z_req) to the controller's <m>_end output, through the instances on it.

Store-only controller = a memory port with one kernel slot (bdc_memport_<aw>_<dw>_2 with the host slot) driven by a
bdc_store_* station.  The monitor counts, per such store, the address tokens ENTERED (rises of the request at the
address channel's producer side: the store-only link's req_in when the channel has a bd_pipe / bd_link in front of the
station, else the station's a_req) and the stores LANDED (rises of the station's z_req = done: the RAM answered), and
at every rise of the controller's <m>_end (memEnd) requires entered == landed and the station's port claim p_req low;
it prints FAIL somon otherwise.  Hierarchy: tb_ps.dut.u.bridge_i.udut.

Mutants (WRONG ON PURPOSE, never for a build anyone believes):
  end    the store's completion no longer reaches the loop token's join: uslt_join_<mc> waits for its mux token only and
         the completion channel is acknowledged at once -- an end join that does not wait for the store.
  order  the station's address is taken from the store-only link's INPUT (the index the loop has now) instead of its
         output (the index paired with this store's data): the pairing the FIFO keeps is dropped.
"""
import os, re, sys

H = "tb_ps.dut.u.bridge_i.udut"


def stores(v):
    """[(inst, a_req, d_req, z_req, p_req, mc_inst)] of every bdc_store_* station."""
    out = []
    for m in re.finditer(r"bdc_store_\w+\s+(\w+)\s*\((.*?)\);", v, re.S):
        body = m.group(2)
        pin = dict(re.findall(r"\.(\w+)\(([^()]*)\)", body))
        mc = re.match(r"(\w+)_s\d+_req$", pin["p_req"]).group(1)
        out.append((m.group(1), pin["a_req"], pin["d_req"], pin["z_req"], pin["p_req"], mc, pin["a_data"]))
    return out


def link_feeding(v, req_net):
    """(inst, kind, req_in, data_in) of the bd_pipe / bd_link whose req_out is req_net, else None."""
    for m in re.finditer(r"(bd_pipe|bd_link)\s+#\(.*?\)\s+(\w+)\s*\((.*?)\);", v, re.S):
        pin = dict(re.findall(r"\.(\w+)\(([^()]*)\)", m.group(3)))
        if pin.get("req_out") == req_net:
            return m.group(2), m.group(1), pin["req_in"], pin.get("data_in")
    return None


def end_port(v, mc):
    m = re.search(r"bd_join\s+#\(\.N\(\d+\)\)\s+%s_uend\s*\((.*?)\);" % re.escape(mc), v, re.S)
    if not m:
        return None, None
    req = re.search(r"\.req\((\w+)\)", m.group(1)).group(1)
    p = re.search(r"assign\s+(\w+_end_req)\s*=\s*%s\s*;" % re.escape(req), v)
    return (p.group(1) if p else None), req


def store_only(v, mc):
    """the controller's port has exactly one kernel slot (bdc_memport[...]_<n> with the host: n = 2)"""
    m = re.search(r"(bdc_memport\w*)\s+#\(.*?\)\s+%s_uport\s*\(" % re.escape(mc), v, re.S)
    return bool(m) and re.search(r"_2$", m.group(1)) is not None and "_arb" not in m.group(1) and "2p" not in m.group(1)


def mutate(v, mode):
    if mode == "none":
        return v, []
    notes = []
    for inst, a_req, d_req, z_req, p_req, mc, a_data in stores(v):
        if not store_only(v, mc):
            continue
        if mode == "end":
            lk = link_feeding(v, z_req.replace("_u_req", "_req")) if z_req.endswith("_u_req") else None
            done = z_req.replace("_u_req", "_req") if z_req.endswith("_u_req") else z_req   # the completion at the join
            m = re.search(r"(bd_join\s+#\(\.N\(2\)\)\s+uslt_join_\w+\s*\(\s*\.rst\(rst\),\s*\.req_in\(\{)%s,\s*(\w+)(\}\),\s*\.ack_out\(\{)%s,\s*(\w+)\}\)"
                          % (re.escape(done), re.escape(done.replace("_req", "_ack"))), v)
            if not m:
                raise SystemExit(f"so_tools mut end: no uslt_join reading {done} for {inst}")
            mux_req, mux_ack = m.group(2), m.group(4)
            v = (v[:m.start()] + f"{m.group(1)}{mux_req}, {mux_req}{m.group(3)}so_mut_dummy_{inst}, {mux_ack}}})"
                 + v[m.end():])
            v = v.replace("endmodule", f"    wire so_mut_dummy_{inst};\n    assign {done.replace('_req', '_ack')} = {done};   "
                          f"// so_tools MUTANT end: the completion acknowledged at once\nendmodule", 1) if False else v
            # put the self-acknowledge right after the join (the kernel module, not the first module of the file)
            k = v.find(f"so_mut_dummy_{inst}, {mux_ack}")
            e = v.find(");", k) + 2
            v = v[:e] + (f"\n    wire so_mut_dummy_{inst};\n    assign {done.replace('_req', '_ack')} = {done};"
                         f"   // so_tools MUTANT end: {inst}'s completion acknowledged at once, the join waits for nothing of it") + v[e:]
            notes.append(f"MUTANT end: {inst} ({mc}): uslt_join waits for {mux_req} only; {done} self-acknowledged")
        elif mode == "order":
            lk = link_feeding(v, a_req)
            if not lk:
                raise SystemExit(f"so_tools mut order: {inst}'s address {a_req} has no link in front of it")
            data_in = lk[3]
            pat = f".a_data({a_data})"
            k = v.find(f"bdc_store_")
            blk = re.search(r"bdc_store_\w+\s+%s\s*\(.*?\);" % re.escape(inst), v, re.S)
            nb = blk.group(0).replace(pat, f".a_data({data_in})")
            assert nb != blk.group(0)
            v = v[:blk.start()] + nb + v[blk.end():]
            notes.append(f"MUTANT order: {inst} ({mc}): a_data {a_data} -> {data_in} (the link {lk[0]}'s input)")
    if not notes:
        raise SystemExit(f"so_tools mut {mode}: no store-only store to mutate")
    return v, notes


def monitor(v):
    L = ["`timescale 1ps/1ps", "// so_tools.py monitor (storeonly helper): per store-only store, entered vs landed at every memEnd", "module so_mon;"]
    n = 0
    for inst, a_req, d_req, z_req, p_req, mc, a_data in stores(v):
        if not store_only(v, mc):
            continue
        port, _ = end_port(v, mc)
        if port is None:
            continue
        lk = link_feeding(v, a_req)
        ent = lk[2] if lk else a_req
        i = n; n += 1
        L += [f"    integer ent{i} = 0, land{i} = 0, ends{i} = 0, bad{i} = 0, maxpend{i} = 0;",
              f"    always @(posedge {H}.{ent}) begin ent{i} = ent{i} + 1; if (ent{i} - land{i} > maxpend{i}) maxpend{i} = ent{i} - land{i}; end",
              f"    always @(posedge {H}.{z_req}) land{i} = land{i} + 1;",
              f"    always @(posedge {H}.{port}) begin",
              f"        ends{i} = ends{i} + 1;",
              f"        if (ent{i} != land{i} || {H}.{p_req} !== 1'b0) begin bad{i} = bad{i} + 1;",
              f"            if (bad{i} <= 5) $display(\"  FAIL somon {inst}: {port} rose at %0t with %0d address(es) entered ({ent}) but %0d store(s) landed ({z_req}), p_req=%b\", $time, ent{i}, land{i}, {H}.{p_req}); end",
              f"        if (ends{i} <= 2 || bad{i} > 0 && bad{i} <= 5) $display(\"  SOMON {inst} end %0d at %0t: entered %0d landed %0d max-pending %0d bad %0d\", ends{i}, $time, ent{i}, land{i}, maxpend{i}, bad{i});",
              f"    end",
              f"    final $display(\"  SOMON-FINAL {inst} ({mc}, {port}): ends %0d entered %0d landed %0d max-pending %0d bad-ends %0d (entered via {ent})\", ends{i}, ent{i}, land{i}, maxpend{i}, bad{i});"]
    L.append("endmodule")
    return "\n".join(L) + "\n", n


def chain(v):
    """forward from each store-only store's z_req to its <m>_end, over request nets, printing each instance passed"""
    insts = []
    for m in re.finditer(r"^\s*(\w+)\s+(?:#\((?:[^;]*?)\)\s+)?(\w+)\s*\((.*?)\);", v, re.S | re.M):
        cell, name, body = m.groups()
        if cell in ("module", "assign", "wire", "input", "output", "reg"):
            continue
        ins = re.findall(r"\.(req_in|req|a_req|d_req|in\d_req|x_req|y_req|ctl_req)\(([^()]*)\)", body)
        outs = re.findall(r"\.(req_out|req|req0|req1|z_req)\(([^()]*)\)", body)
        insts.append((cell, name, ins, outs))
    assigns = dict((b, a) for a, b in re.findall(r"assign\s+(\w+_req)\s*=\s*(\w+_req)\s*;", v))
    res = []
    for inst, a_req, d_req, z_req, p_req, mc, a_data in stores(v):
        if not store_only(v, mc):
            continue
        port, memend = end_port(v, mc)
        from collections import deque
        q = deque([(z_req, [f"{inst}.z_req"])]); seen = {z_req}; found = None
        while q and not found:
            net, path = q.popleft()
            nets = [net] + ([assigns[net]] if net in assigns else [])
            for nn in nets:
                if nn.endswith("_end_req") and nn == port:
                    found = path + [port]; break
                for cell, name, ins, outs in insts:
                    if name == inst:
                        continue
                    hit = []
                    for _, x in ins:
                        xs = [s.strip() for s in x.strip("{}").split(",")]
                        if nn in xs:
                            hit.append(nn)
                    if hit:
                        for p, o in outs:
                            if cell.startswith("bd_join") and p != "req":
                                continue
                            if p == "req" and not cell.startswith("bd_join") and not cell.startswith("bd_steer"):
                                pass
                            for oo in [s.strip() for s in o.strip("{}").split(",")]:
                                if oo and oo not in seen and oo != nn:
                                    seen.add(oo); q.append((oo, path + [f"{cell} {name} -> {oo}"]))
        res.append((inst, mc, port, found))
    return res


def main():
    cmd = sys.argv[1]
    if cmd == "post":
        mode, path = sys.argv[2], sys.argv[3]
        v = open(path).read()
        v, notes = mutate(v, mode)
        open(path, "w").write(v)
        mon, n = monitor(v)
        open(os.path.join(os.path.dirname(path), "so_mon.v"), "w").write(mon)
        for x in notes:
            print("so_tools:", x)
        print(f"so_tools: monitor on {n} store-only store(s) -> {os.path.dirname(path)}/so_mon.v")
    elif cmd == "chain":
        v = open(sys.argv[2]).read()
        for inst, mc, port, found in chain(v):
            print(f"{inst} ({mc}) -> {port}: " + ("REACHES through:\n    " + "\n    ".join(found) if found else "NO PATH"))
    else:
        raise SystemExit(__doc__)


if __name__ == "__main__":
    main()
