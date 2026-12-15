"""The lap cut (rule E, flow v29; audit T265 recommendation 3: with GATE_LAPS_OFF = False every test passed).

At a bd_steer, rule E's request walk may not leave the select pin of any bd_steer by its select -> output arc, nor
pass through the steer being checked (skew.py, "The lap cut").  A bd_mux's select arcs are NOT cut.  These fail when
GATE_LAPS_OFF is False, or when the cut takes the wrong pins."""
import sys

sys.path.insert(0, str(__file__).rsplit("/", 1)[0])
_argv = sys.argv[:]
sys.argv = _argv[:1]            # skew.py reads its own argv at import time
try:
    import skew
finally:
    sys.argv = _argv

CHECKS = [("bd_steer", "u.st", "u.st/LUT", "u.st/LUT/A1", "u.st/LUT/A2"),
          ("bd_steer", "u.st2", "u.st2/LUT", "u.st2/LUT/A1", "u.st2/LUT/A3"),
          ("bd_mux", "u.mx", "u.mx/LUT", "u.mx/LUT/A4", "u.mx/LUT/A5")]
EDGES = {"u.st/LUT/A2": [("u.st/LUT/O6", 120)],          # a steer's select -> output arc: cut
         "u.st2/LUT/A3": [("u.st2/LUT/O5", 110)],        # a sibling steer's: cut too
         "u.mx/LUT/A5": [("u.mx/LUT/O6", 130)],          # a mux's select: kept
         "u.st/LUT/A1": [("u.st/LUT/O6", 100)],          # a request arc: kept
         "u.l/Q": [("u.st/LUT/A2", 300), ("u.mx/LUT/A5", 310)]}


def test_steer_select_arcs_are_cut_and_nothing_else():
    g, sel = skew.lap_cut_edges(CHECKS, EDGES)
    assert sel == {"u.st/LUT/A2", "u.st2/LUT/A3"}
    assert "u.st/LUT/A2" not in g and "u.st2/LUT/A3" not in g
    assert g["u.mx/LUT/A5"] == EDGES["u.mx/LUT/A5"] and g["u.st/LUT/A1"] == EDGES["u.st/LUT/A1"]
    assert g["u.l/Q"] == EDGES["u.l/Q"]                  # arrivals AT a cut select pin are still recorded


def test_the_walk_to_a_steer_stops_at_the_steer_itself():
    assert skew.lap_launch("bd_steer", False) is True
    assert skew.lap_launch("bd_mux", False) is False


def test_the_cut_is_on():
    assert skew.GATE_LAPS_OFF is True
