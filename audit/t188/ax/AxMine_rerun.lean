import Formal.Rewrite.Board.AutoQuadrecBQ13
open Formal.Net.AutoQuadrecBQ13
-- headline theorem and its non-vacuity witness
#print axioms Formal.Net.AutoQuadrecBQ13.auto_computes
#print axioms Formal.Net.AutoQuadrecBQ13.witness
-- the pieces, separately
#print axioms Formal.Net.AutoQuadrecBQ13.reach_kC
#print axioms Formal.Net.AutoQuadrecBQ13.hM
#print axioms Formal.Net.AutoQuadrecBQ13.cover
#print axioms Formal.Net.QuadrecBQ13Hw.seg0
#print axioms Formal.Net.QuadrecBQ13Hw.seg1
#print axioms Formal.Net.QuadrecBQ13Hw.seg2
#print axioms Formal.Net.QuadrecBQ13Hw.seg3
#print axioms Formal.Net.GcdHw.determinate
#print axioms Formal.Net.GcdHw.no_longer
#print axioms Formal.Net.Auto.sim_call
set_option pp.all false in
#check @Formal.Net.AutoQuadrecBQ13.auto_computes
#print Formal.Net.AutoQuadrecBQ13.kC
#print Formal.Net.AutoQuadrecBQ13.St
#print Formal.Net.AutoQuadrecBQ13.G
