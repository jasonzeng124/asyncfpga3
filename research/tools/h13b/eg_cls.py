#!/usr/bin/env python3
"""eg_cls.py -- the cell classes eg_split.py and eg_bounds.py share (helper h13b): an event-graph node's cell name ->
its class (see eg_split.py's docstring), and which rising arcs sit on a forward request path (matched against data)."""
import re

CH = re.compile(r"\.(udly|rdly|uack|us)\.chain\.g\[(\d+)\]")


def inst_of(cell):
    if not cell.startswith("bridge_i.udut."):
        return cell
    return cell[len("bridge_i.udut."):].split(".")[0].split("$")[0]


def stage_of(cell):
    m = re.search(r"stage\[(\d+)\]", cell)
    return int(m.group(1)) if m else None


def klass(cell, laststage):
    m = CH.search(cell)
    inst = inst_of(cell)
    if m:
        kind = m.group(1)
        if kind == "udly":
            return "line"
        if kind == "uack":
            return "dack"
        if kind == "us":
            return "memline"
        s = stage_of(cell)
        if s is not None and s < laststage.get(inst, 0):
            return "sdelay"
        return "linkdelay"
    if re.search(r"\.umem\d+\.(usetup|uco)\.chain", cell):
        return "memline"
    if cell.endswith(".uor"):
        return "uor"
    if re.search(r"\.ctl\.u\.u(\$LUT6)?$", cell):
        return "linkC"
    if re.search(r"\.ctl\.u\.u\$LUT5$", cell):
        return "linkC_hold"
    if ".ujoin." in cell:
        return "joinC"
    if inst.startswith("ucond_br"):
        return "steerjoin" if inst.endswith("_j") else ("steer_ackOR" if cell.endswith(".uack") else "steer")
    if inst.startswith("ufork"):
        return "forkC"
    if inst.startswith("umux"):
        return "mux"
    if inst.startswith("ucontrol_merge") or inst.startswith("umerge"):
        return "merge"
    if "mem" in inst:
        return "mem"
    return "ctl_other"



ACKSRC = ("dack", "forkC", "steer_ackOR", "linkC_hold")


def matched(cls_v, edge, cls_u):
    """a rising arc on a forward request path: into a join C-tree, steer, mux / merge, memory control or other control
    LUT, or into a link C-element from its request side.  The data launches when the source stage's C rises and the
    line is sized so the request arrives after it, so a shorter wire here only makes the sizer add elements."""
    return edge == "R" and (cls_v in ("joinC", "steerjoin", "steer", "mux", "merge", "mem", "ctl_other") or
                            (cls_v == "linkC" and cls_u not in ACKSRC))
