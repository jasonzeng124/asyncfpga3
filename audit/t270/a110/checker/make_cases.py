"""Writes adversarial inputs for samecond_check.py into cases/, and expect.tsv:
name, truth (MISCOMPILE = a same-target cond_br with a differing argument, which lower-cf-to-handshake miscompiles;
SAFE_SAME = same target with all-equal or no arguments, lowered correctly (lower/v_equal_args, v_noargs);
OK = no same-target cond_br; NOTREAL = text dynamatic-opt never prints), and a note."""
import os
H = "module {\n  func.func @k(%arg0: i32, %arg1: i32) -> i32 {\n"
T = "  }\n}\n"
cases = {
 # name: (body, truth, note)
 "gy7_line": ('    cf.cond_br %5, ^bb3(%c-2147483606_i32, %4, %c-2147483438_i32 : i32, i32, i32), ^bb3(%6, %4, %c-5_i32_0 : i32, i32, i32) {handshake.name = "cond_br2"}\n', "MISCOMPILE", "formal's gy7 line"),
 "equal_args": ('    cf.cond_br %5, ^bb3(%6, %4 : i32, i32), ^bb3(%6, %4 : i32, i32) {handshake.name = "cond_br2"}\n', "SAFE_SAME", "all args equal"),
 "no_args": ('    cf.cond_br %5, ^bb3, ^bb3 {handshake.name = "cond_br2"}\n', "SAFE_SAME", "no block args"),
 "bb1_vs_bb10": ('    cf.cond_br %5, ^bb1(%a : i32), ^bb10(%b : i32) {handshake.name = "cond_br2"}\n', "OK", "prefix labels"),
 "bb10_vs_bb1": ('    cf.cond_br %5, ^bb10(%a : i32), ^bb1(%b : i32)\n', "OK", "prefix labels, reversed"),
 "bb10_vs_bb100": ('    cf.cond_br %5, ^bb10, ^bb100\n', "OK", "prefix labels"),
 "same_bb10": ('    cf.cond_br %5, ^bb10(%a : i32), ^bb10(%b : i32)\n', "MISCOMPILE", "two-digit label"),
 "multiline_split_succ": ('    cf.cond_br %5, ^bb3(%a : i32),\n        ^bb3(%b : i32) {handshake.name = "cond_br2"}\n', "MISCOMPILE", "successors on two lines (not printed by dynamatic-opt)"),
 "multiline_split_args": ('    cf.cond_br %5, ^bb3(%a,\n %b : i32, i32), ^bb3(%c, %d : i32, i32)\n', "MISCOMPILE", "args wrap, 1 label on line 1, 1 on line 2"),
 "multiline_cond_alone": ('    cf.cond_br %5,\n      ^bb3(%a : i32), ^bb3(%b : i32)\n', "MISCOMPILE", "both labels on the next line"),
 "multiline_attr_next": ('    cf.cond_br %5, ^bb3(%a : i32), ^bb3(%b : i32)\n      {handshake.name = "cond_br2"}\n', "MISCOMPILE", "attr dict on the next line"),
 "generic_form": ('    "cf.cond_br"(%5, %a, %b) [^bb3, ^bb3] <{operandSegmentSizes = array<i32: 1, 1, 1>}> {handshake.name = "cond_br2"} : (i1, i32, i32) -> ()\n', "MISCOMPILE", "generic op form"),
 "generic_form_ok": ('    "cf.cond_br"(%5, %a, %b) [^bb3, ^bb4] <{operandSegmentSizes = array<i32: 1, 1, 1>}> : (i1, i32, i32) -> ()\n', "OK", "generic op form, distinct"),
 "weights": ('    cf.cond_br %5 weights([1, 3]), ^bb3(%a : i32), ^bb3(%b : i32)\n', "MISCOMPILE", "branch weights syntax"),
 "spaces": ('    cf.cond_br   %5 ,  ^bb3 ( %a : i32 ) ,  ^bb3 ( %b : i32 )\n', "MISCOMPILE", "extra spaces"),
 "comment_trailing_label": ('    cf.cond_br %5, ^bb3(%a : i32), ^bb4(%b : i32) // was ^bb3\n', "OK", "trailing comment with a label"),
 "comment_line": ('    // cf.cond_br %5, ^bb3(%a : i32), ^bb3(%b : i32)\n    cf.br ^bb3(%a : i32)\n', "NOTREAL", "commented-out cond_br"),
 "attr_string_label": ('    cf.cond_br %5, ^bb3(%a : i32), ^bb4(%b : i32) {note = "to ^bb3"}\n', "OK", "a ^bb label inside a string attr"),
 "attr_string_condbr": ('    %x = arith.addi %a, %b {note = "cf.cond_br"} : i32\n', "NOTREAL", "the op name inside a string attr"),
 "label_suffix_dot": ('    cf.cond_br %5, ^bb1.a(%a : i32), ^bb1.b(%b : i32)\n', "NOTREAL", "custom labels ^bb1.a / ^bb1.b (two blocks)"),
 "label_suffix_us": ('    cf.cond_br %5, ^bb1_a(%a : i32), ^bb1_a(%b : i32)\n', "MISCOMPILE", "custom label ^bb1_a twice"),
 "label_named": ('    cf.cond_br %5, ^exit(%a : i32), ^exit(%b : i32)\n', "MISCOMPILE", "custom label ^exit twice"),
 "nested_region": ('    %r = scf.execute_region -> i32 {\n      cf.cond_br %5, ^bb1(%a : i32), ^bb1(%b : i32)\n    ^bb1(%z: i32):\n      scf.yield %z : i32\n    }\n', "MISCOMPILE", "cond_br inside a region"),
 "two_on_one_line": ('    cf.cond_br %5, ^bb3, ^bb4 ; cf.cond_br %6, ^bb5(%a : i32), ^bb5(%b : i32)\n', "NOTREAL", "two ops on one line"),
 "llvm_cond_br": ('    llvm.cond_br %5, ^bb3(%a : i32), ^bb3(%b : i32)\n', "NOTREAL", "llvm dialect (not lowered by this pass)"),
 "switch_dup": ('    cf.switch %arg1 : i32, [\n      default: ^bb1(%arg0 : i32),\n      1: ^bb1(%c7 : i32)\n    ]\n', "LOUD_FAIL", "cf.switch: lower-cf-to-handshake rejects any switch (lower/v_switch*.err)"),
 "switch_one_line": ('    cf.switch %arg1 : i32, [default: ^bb1(%arg0 : i32), 1: ^bb1(%c7 : i32)]\n', "LOUD_FAIL", "cf.switch on one line"),
 "pred_comment": ('  ^bb3(%12: i32):  // 3 preds: ^bb0, ^bb2, ^bb2\n', "OK", "block header comment listing a duplicate pred"),
 "condbr_prefix_word": ('    cf.cond_br_x %5, ^bb3(%a : i32), ^bb3(%b : i32)\n', "NOTREAL", "an op named cf.cond_br_x"),
 "condbr_in_ssa": ('    %cf.cond_br = arith.addi %a, %b : i32\n', "NOTREAL", "SSA name containing cf.cond_br"),
 "cr_line_end": ('    cf.cond_br %5, ^bb3(%a : i32), ^bb3(%b : i32)\r\n', "MISCOMPILE", "CRLF line ending"),
 "tab_sep": ('\tcf.cond_br\t%5,\t^bb3(%a : i32),\t^bb3(%b : i32)\n', "MISCOMPILE", "tabs"),
 "bom_first_line": ('﻿cf.cond_br %5, ^bb3(%a : i32), ^bb3(%b : i32)\n', "MISCOMPILE", "BOM"),
}
os.makedirs("cases", exist_ok=True)
with open("expect.tsv", "w") as e:
    for name, (body, truth, note) in cases.items():
        with open(f"cases/{name}.mlir", "w", newline="") as f:
            f.write(H + body + T)
        e.write(f"{name}\t{truth}\t{note}\n")
