"""bd_c2n_split (rtl/bd_ce.v) must read, to every rule, as the bd_c2n it replaces.

nextpnr splits the cell's fractured LUT6_2 into <C>$LUT6 (O6 = q, every reader) and <C>$LUT5 (O5 = h, the hold loop,
read only by the site's own pin).  tighten.parse_sdf folds the pair back into one instance <C> whose O6 feeds its own
pin, the loop's delay being h's net plus the O5 half's extra IOPATH delay; canon_routed_cells does the same to the
routed JSON.  Without the fold, <C>$LUT6/O6 feeds no pin of its own instance, so storage_nodes() would not count it
and every rule walk would cross the link's C node.
"""
import pathlib
import sys
import tempfile

sys.path.insert(0, str(__file__).rsplit("/", 2)[0])
import tighten

C = "top.ulink_a.ctl.u.u"
E = r"top.ulink_a.ctl.u.u\$LUT"

# the shape nextpnr writes: the top cell's INTERCONNECTs first, then one CELL block per half
SDF = f"""(DELAYFILE
  (CELL
    (CELLTYPE "top")
    (INSTANCE )
    (DELAY
      (ABSOLUTE
        (INTERCONNECT top.req/O6 {E}6/A1 (300:300:300) (300:300:300))
        (INTERCONNECT top.req/O6 {E}5/A1 (300:300:300) (300:300:300))
        (INTERCONNECT top.ack/O6 {E}6/A2 (400:400:400) (400:400:400))
        (INTERCONNECT top.ack/O6 {E}5/A2 (400:400:400) (400:400:400))
        (INTERCONNECT {E}5/O5 {E}6/A5 (444:444:444) (444:444:444))
        (INTERCONNECT {E}5/O5 {E}5/A5 (444:444:444) (444:444:444))
        (INTERCONNECT {E}6/O6 top.ulink_a.lat.pair\\[0\\].u\\$LUT6/A3 (970:970:970) (970:970:970))
        (INTERCONNECT {E}6/O6 top.ulink_a.lat.pair\\[0\\].u\\$LUT5/A3 (970:970:970) (970:970:970))
      )
    )
  )
  (CELL
    (CELLTYPE "SLICE_LUTX")
    (INSTANCE {E}5)
    (DELAY
      (ABSOLUTE
        (IOPATH A1 O5 (152:152:152) (152:152:152))
        (IOPATH A2 O5 (150:150:150) (150:150:150))
        (IOPATH A5 O5 (118:118:118) (118:118:118))
      )
    )
  )
  (CELL
    (CELLTYPE "SLICE_LUTX")
    (INSTANCE {E}6)
    (DELAY
      (ABSOLUTE
        (IOPATH A1 O6 (124:124:124) (124:124:124))
        (IOPATH A2 O6 (124:124:124) (124:124:124))
        (IOPATH A5 O6 (124:124:124) (124:124:124))
      )
    )
  )
)
"""


def parsed():
    with tempfile.NamedTemporaryFile("w", suffix=".sdf", delete=False) as f:
        f.write(SDF)
    try:
        return tighten.parse_sdf(pathlib.Path(f.name))
    finally:
        pathlib.Path(f.name).unlink()


def test_fold_is_bd_c2n_shaped():
    edges, celltype, n_io, n_ic = parsed()
    names = set(edges) | {d for lst in edges.values() for d, _ in lst}
    assert not any("ctl.u.u$LUT" in n for n in names)               # one instance, under bd_c2n's name
    assert C in celltype and C + "$LUT5" not in celltype
    # the loop: h's net (444) + the largest O5 - O6 IOPATH difference over shared pins (152 - 124 = 28)
    assert (C + "/A5", 444 + 28) in edges[C + "/O6"]
    # the inputs reach the O6 half's pins once each; the O5 half's copies and IOPATHs are gone
    assert edges["top.req/O6"] == [(C + "/A1", 300)]
    assert sorted(edges[C + "/A1"]) == [(C + "/O6", 124)]
    assert n_io == 3
    # q still drives its readers
    assert ("top.ulink_a.lat.pair[0].u$LUT6/A3", 970) in edges[C + "/O6"]


def test_storage_counts_the_c_node():
    edges, *_ = parsed()
    assert C + "/O6" in tighten.storage_nodes(edges)


def test_negative_control_without_the_fold():
    """The same SDF with the fold switched off: the C node is not storage.  This is the failure the fold exists for,
    so the test above can fail."""
    saved = tighten.split_c
    tighten.split_c = lambda inst: (inst, None)
    try:
        edges, *_ = parsed()
    finally:
        tighten.split_c = saved
    st = tighten.storage_nodes(edges)
    assert C + "$LUT6/O6" not in st and C + "/O6" not in st


def test_routed_cells():
    cells = {
        C + "$LUT6": {"type": "SLICE_LUTX", "connections": {"A1": [10], "A2": [11], "A5": [12], "O6": [13]}},
        C + "$LUT5": {"type": "SLICE_LUTX", "connections": {"A1": [10], "A2": [11], "A5": [12], "O5": [12]}},
        "top.other.u": {"type": "SLICE_LUTX", "connections": {"A1": [13], "O6": [14]}},
    }
    out = tighten.canon_routed_cells(cells)
    assert set(out) == {C, "top.other.u"}
    assert out[C]["connections"]["A5"] == [13]                      # the pin that read h reads q, as in bd_c2n
    assert out[C]["connections"]["A1"] == [10]
    assert out["top.other.u"] is cells["top.other.u"]
    plain = {"top.other.u": cells["top.other.u"]}
    assert tighten.canon_routed_cells(plain) is plain                # a bd_c2n netlist is returned as it is


if __name__ == "__main__":
    for name, fn in list(globals().items()):
        if name.startswith("test_"):
            fn()
            print("ok", name)
