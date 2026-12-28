"""bd_latch_rst bits (<link>.lat.gbit[i].u, bdc's bdc_link_rst / bdc_pipe_rst) are a link's latch to every rule.

Unrecognised (before 2026-12-22) a gbit LUT was a state node that is not a latch, i.e. a CONTROLLER to rule H, whose
"enables" were the next link's data pins (the ucap failure tighten.py's RE_BD_LATCH note records), and never an
upstream link to rule A.  And its fourth input, the reset, must not be read as data: rule H would time the reset's
driver as an "outside" source against the latch's close.
"""
from collections import defaultdict
import sys

sys.path.insert(0, str(__file__).rsplit("/", 2)[0])
import tighten


def graph(arcs):
    edges = defaultdict(list)
    back = defaultdict(set)
    for src, dst, d in arcs:
        edges[src].append((dst, d))
        back[dst].add(src)
    return edges, back


def reset_link():
    """tx (plain bd_latch) -> xor -> rx (bd_latch_rst, two bits); one reset flop drives both controllers and rx's
    latch bits on A4 (the packer's pin for I3)."""
    arcs = [
        ("rx.ctl.u.u/O6", "rx.lat.gbit[0].u/A2", 150),
        ("rx.lat.gbit[0].u/A2", "rx.lat.gbit[0].u/O6", 120),
        ("rx.ctl.u.u/O6", "rx.lat.gbit[1].u/A2", 900),
        ("rx.lat.gbit[1].u/A2", "rx.lat.gbit[1].u/O6", 120),
        ("rx.lat.gbit[0].u/O6", "rx.lat.gbit[0].u/A3", 50),
        ("rx.lat.gbit[1].u/O6", "rx.lat.gbit[1].u/A3", 50),
        ("rst_r/Q", "rx.lat.gbit[0].u/A4", 400),
        ("rst_r/Q", "rx.lat.gbit[1].u/A4", 450),
        ("rx.lat.gbit[0].u/A4", "rx.lat.gbit[0].u/O6", 120),
        ("rx.lat.gbit[1].u/A4", "rx.lat.gbit[1].u/O6", 120),
        ("rst_r/Q", "rx.ctl.u.u/A5", 300),
        ("rst_r/Q", "tx.ctl.u.u/A5", 300),
        ("tx.ctl.u.u/O6", "tx.lat.pair[0].u$LUT5/I1", 200),
        ("tx.lat.pair[0].u$LUT5/I1", "tx.lat.pair[0].u$LUT5/O5", 120),
        ("tx.lat.pair[0].u$LUT5/O5", "xor.u/I0", 250),
        ("xor.u/I0", "xor.u/O6", 120),
        ("xor.u/O6", "rx.lat.gbit[0].u/A1", 250),
        ("xor.u/O6", "rx.lat.gbit[1].u/A1", 250),
        ("rx.lat.gbit[0].u/O6", "umux.uj0/A1", 300),
    ]
    return graph(arcs)


def test_gbit_bits_are_latches():
    for inst in ("rx.lat.gbit[0].u", "a.many.stage[1].u.lat.gbit[12].u"):
        assert tighten.RE_BD_LATCH.search(inst)
        assert tighten.RE_LATCH_STOP.match(inst.rsplit("rx.", 1)[-1])
    assert tighten.upstream_bd_links(["rx.lat.gbit[0].u/O6", "q.lat.pair[0].u$LUT5/O5"]) == ("q", "rx")
    # the frozen bd_latch names match as before
    assert tighten.RE_BD_LATCH.search("rx.lat.odd.u") and tighten.RE_BD_LATCH.search("rx.lat.pair[3].u$LUT6")
    assert not tighten.RE_BD_LATCH.search("rx.ctl.u.u")


def test_a_gbit_bit_is_not_a_controller():
    edges, _ = reset_link()
    assert tighten.latch_enables(edges, "rx.lat.gbit[0].u/O6") == []
    assert sorted(tighten.latch_enables(edges, "rx.ctl.u.u/O6")) == [("rx.lat.gbit[0].u/A2", 150),
                                                                     ("rx.lat.gbit[1].u/A2", 900)]


def test_the_reset_pin_is_not_data():
    edges, back = reset_link()
    en = {p for p, _ in tighten.latch_enables(edges, "rx.ctl.u.u/O6")}
    insts = {tighten.pin_split(p)[0] for p in en}
    assert tighten.latch_data_pins(back, insts, en) == {"rx.lat.gbit[0].u/A1", "rx.lat.gbit[1].u/A1"}


def test_a_data_pin_from_elsewhere_is_still_data():
    # a third input driven by something the controller does not read stays a data pin (the exclusion is the reset's
    # net, found through the link's own controller, not "every extra pin")
    edges, back = reset_link()
    back["rx.lat.gbit[1].u/A5"].add("other.u/O6")
    en = {p for p, _ in tighten.latch_enables(edges, "rx.ctl.u.u/O6")}
    insts = {tighten.pin_split(p)[0] for p in en}
    assert "rx.lat.gbit[1].u/A5" in tighten.latch_data_pins(back, insts, en)
