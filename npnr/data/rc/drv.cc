// drv.cc -- development driver of nextpnr/xilinx/xray_rc_core.cc: xray_delay.py's inputs (a routed JSON and
// nextpnr's SDF of it) through the C++ port, for checks without a nextpnr run.  Not part of nextpnr.
//   drv ROUTED.json NEXTPNR.sdf OUT.sdf OUT_arcs.tsv [OUT_raw.tsv]   (log on stderr)
#include "../../nextpnr/xilinx/xray_rc_core.cc"
#include <iostream>

using namespace xray_rc;

struct JDesign : DesignView
{
    JVal root;
    std::unordered_map<std::string, const JVal *> cells;
    struct NetRec
    {
        std::string name, routing;
        bool has_route = false;
    };
    std::unordered_map<long long, NetRec> nets;
    explicit JDesign(const std::string &path)
    {
        root = parse_json_file(path);
        const JVal *top = root.get("modules")->get("top");
        for (auto &kv : top->get("cells")->o)
            cells[kv.first] = &kv.second;
        for (auto &kv : top->get("netnames")->o) {
            const JVal *bits = kv.second.get("bits");
            if (bits->a.empty())
                continue;
            long long b = jint(bits->a[0]);
            auto &n = nets[b];
            if (n.name.empty() && !n.has_route && n.routing.empty())
                n.name = kv.first; // netname.setdefault
            const JVal *at = kv.second.get("attributes");
            const JVal *r = at ? at->get("ROUTING") : nullptr;
            if (r && !r->s.empty() && !n.has_route) {
                n.routing = r->s; // routes.setdefault
                n.has_route = true;
            }
        }
    }
    CellH findCell(const std::string &name) const override
    {
        auto f = cells.find(name);
        return f == cells.end() ? nullptr : f->second;
    }
    std::string cellType(CellH c) const override { return ((const JVal *)c)->get("type")->s; }
    std::string cellBel(CellH c) const override
    {
        const JVal *a = ((const JVal *)c)->get("attributes");
        const JVal *b = a ? a->get("NEXTPNR_BEL") : nullptr;
        return b ? b->s : "";
    }
    bool cellParam(CellH c, const std::string &k, std::string &v) const override
    {
        const JVal *p = ((const JVal *)c)->get("parameters");
        const JVal *x = p ? p->get(k.c_str()) : nullptr;
        if (!x)
            return false;
        v = x->s;
        return true;
    }
    bool cellConn(CellH c, const std::string &port, NetH &net) const override
    {
        const JVal *cn = ((const JVal *)c)->get("connections");
        const JVal *x = cn ? cn->get(port.c_str()) : nullptr;
        if (!x)
            return false;
        if (x->a.empty())
            throw std::runtime_error("connections[" + port + "] is empty (xray_delay.py: IndexError)");
        long long b = jint(x->a[0]);
        auto f = nets.find(b);
        net = f == nets.end() ? nullptr : &f->second;
        return true;
    }
    std::string netName(NetH n) const override { return ((const NetRec *)n)->name; }
    bool netHasRoute(NetH n) const override { return ((const NetRec *)n)->has_route; }
    void netRoute(NetH n, std::vector<std::pair<std::string, std::string>> &par) const override
    {
        par.clear();
        const std::string &r = ((const NetRec *)n)->routing;
        std::vector<std::string> f;
        size_t p = 0;
        while (true) {
            size_t q = r.find(';', p);
            f.push_back(r.substr(p, q == std::string::npos ? std::string::npos : q - p));
            if (q == std::string::npos)
                break;
            p = q + 1;
        }
        for (size_t i = 0; i + 2 < f.size(); i += 3)
            par.push_back({f[i], f[i + 1]});
    }
};

int main(int argc, char **argv)
{
    if (argc == 3 && std::string(argv[1]) == "--dump-nodes") {
        // every node of the model, in prjxray's dict order, its wires in set order: "tile/wire tile/wire ..."
        const Db &db = database(&std::cerr);
        std::ofstream o(argv[2]);
        for (size_t n = 0; n + 1 < db.node_off.size(); n++) {
            for (int i = db.node_off[n]; i < db.node_off[n + 1]; i++) {
                int fl = db.node_w[i], t = db.flatTile(fl);
                o << (i > db.node_off[n] ? " " : "") << db.tiles[t].name << "/" << db.tt(t).wires[fl - db.tiles[t].base];
            }
            o << "\n";
        }
        return 0;
    }
    if (argc < 5) {
        std::cerr << "usage: drv ROUTED.json NEXTPNR.sdf OUT.sdf OUT_arcs.tsv [OUT_raw.tsv]\n";
        return 1;
    }
    try {
        auto t0 = std::chrono::steady_clock::now();
        database(&std::cerr);
        auto t1 = std::chrono::steady_clock::now();
        JDesign d(argv[1]);
        std::string tmpl = read_file(argv[2]);
        auto t2 = std::chrono::steady_clock::now();
        XrayRc x(d);
        Result res;
        std::ofstream so(argv[3]);
        x.run(tmpl, &so, res);
        so.close();
        std::ofstream ao(argv[4]);
        writeArcs(res, ao);
        ao.close();
        if (argc > 5) {
            std::ofstream ro(argv[5]);
            writeArcs(res, ro, true);
        }
        auto t3 = std::chrono::steady_clock::now();
        writeLog(res, std::cerr);
        fprintf(stderr, "drv: db %.2f s, read json+sdf %.2f s, compute+write %.2f s (run() %.2f s, CPU %.2f s)\n",
                std::chrono::duration<double>(t1 - t0).count(), std::chrono::duration<double>(t2 - t1).count(),
                std::chrono::duration<double>(t3 - t2).count(), res.seconds, res.cpu_seconds);
        if (const char *sp = getenv("XRAY_RC_SELECT")) {
            // the subset of the later milestones: rows only (no SDF text), a fresh XrayRc each (no cached nets)
            Result whole, sub;
            {
                XrayRc xw(d);
                xw.run(tmpl, nullptr, whole);
            }
            Options o;
            o.select_net = o.select_cell = Options::prefix(sp);
            // XRAY_RC_SELECT_CELL: the cells' prefix apart ("-": no cell arcs, the route-dependent arcs only)
            if (const char *cp = getenv("XRAY_RC_SELECT_CELL")) {
                if (!strcmp(cp, "-"))
                    o.select_cell = [](const std::string &) { return false; };
                else
                    o.select_cell = Options::prefix(cp);
            }
            XrayRc xs(d, o);
            xs.run(tmpl, nullptr, sub);
            std::ofstream sa(std::string(argv[4]) + ".select.tsv");
            writeArcs(sub, sa);
            if (argc > 5) {
                std::ofstream sr(std::string(argv[5]) + ".select.tsv");
                writeArcs(sub, sr, true);
            }
            fprintf(stderr,
                    "drv: rows only, whole design: %zu arcs, %lld nets, %.2f s (CPU %.2f s); subset '%s': %zu arcs, "
                    "%lld nets, %lld arcs skipped, %.2f s (CPU %.2f s)\n",
                    whole.rows.size(), whole.n_nets, whole.seconds, whole.cpu_seconds, sp, sub.rows.size(),
                    sub.n_nets, sub.n_skipped, sub.seconds, sub.cpu_seconds);
        }
        return res.unresolved ? 2 : 0;
    } catch (std::exception &e) {
        std::cerr << e.what() << "\n";
        return 1;
    }
}
