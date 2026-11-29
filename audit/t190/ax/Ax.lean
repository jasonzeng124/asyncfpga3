import Formal.Rewrite.PlainRoutePassInst.Controls
import Formal.Rewrite.PlainRoutePassInst.Nested
-- the general pass
#print axioms Formal.Rewrite.PlainRoutePass.route_forward
#print axioms Formal.Rewrite.PlainRoutePass.route_backward
#print axioms Formal.Rewrite.PlainRoutePass.parts
#print axioms Formal.Rewrite.PlainRoutePass.inv_rs2
-- ClassMap's main theorems
#print axioms Formal.Rewrite.ClassMap.forward
#print axioms Formal.Rewrite.ClassMap.backward
#print axioms Formal.Rewrite.ClassMap.fire_compat
#print axioms Formal.Rewrite.ClassMap.lock_compat
-- instances
#print axioms Formal.Rewrite.PlainRoutePassInst.Brhash.hcheck
#print axioms Formal.Rewrite.PlainRoutePassInst.Brhash.hRen
#print axioms Formal.Rewrite.PlainRoutePassInst.Brhash.out_kept
#print axioms Formal.Rewrite.PlainRoutePassInst.Brhash.pass_forward
#print axioms Formal.Rewrite.PlainRoutePassInst.Brhash.pass_backward
#print axioms Formal.Rewrite.PlainRoutePassInst.Nested.hcheck
#print axioms Formal.Rewrite.PlainRoutePassInst.Nested.hRen
#print axioms Formal.Rewrite.PlainRoutePassInst.Nested.out_kept
#print axioms Formal.Rewrite.PlainRoutePassInst.Nested.pass_forward
#print axioms Formal.Rewrite.PlainRoutePassInst.Nested.pass_backward
-- controls
#print axioms Formal.Rewrite.PlainRoutePassInst.Controls.control_guard_ne
#print axioms Formal.Rewrite.PlainRoutePassInst.Controls.control_guard_ne_values
#print axioms Formal.Rewrite.PlainRoutePassInst.Controls.control_class_drop
#print axioms Formal.Rewrite.PlainRoutePassInst.Controls.control_compute
#print axioms Formal.Rewrite.PlainRoutePassInst.Controls.control_ok
-- the statements as elaborated
#check @Formal.Rewrite.PlainRoutePass.route_forward
#check @Formal.Rewrite.PlainRoutePass.route_backward
#print Formal.Rewrite.PlainRoutePass.changed
#print Formal.Net.Kahn.Terminal
#print Formal.Net.Kahn.Run
