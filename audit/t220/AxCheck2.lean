import Formal.Rewrite.StoreToken
import Formal.Rewrite.MemOrder
import Formal.Rewrite.StoreGraph
import Formal.Rewrite.StoreGraph.Inst.FillMemController1
import Formal.Rewrite.StoreGraph.Inst.IfConvertMemController2
import Formal.Rewrite.StoreGraph.Inst.ImageResizeMemController1
import Formal.Rewrite.StoreGraph.Inst.LoopPathMemController3
import Formal.Rewrite.StoreGraph.Inst.MulExampleMemController1
import Formal.Rewrite.StoreGraph.Inst.NestedLoopMemController3
import Formal.Rewrite.StoreGraph.Inst.ShareTest2MemController1
import Formal.Rewrite.StoreGraph.Inst.SingleLoopMemController3
import Formal.Rewrite.StoreGraph.Inst.TestFlattenArrayMemController2
import Formal.Rewrite.StoreGraph.Inst.TestMemory1MemController1
import Formal.Rewrite.StoreGraph.Inst.TestMemory2MemController1
import Formal.Rewrite.StoreGraph.Inst.TestStdintMemController1
import Formal.Rewrite.StoreGraph.Inst.VectorRescaleMemController1

#print axioms Formal.Rewrite.StoreGraph.getElem?_mem
#print axioms Formal.Rewrite.StoreGraph.ringOK_of
#print axioms Formal.Rewrite.StoreGraph.memEnd_after_stores_g
#print axioms Formal.Rewrite.StoreGraph.memEnd_after_stores_gM
#print axioms Formal.Rewrite.StoreGraph.exitjoin_after_stores_g
#print axioms Formal.Rewrite.StoreGraph.Inst.FillMemController1.hw
#print axioms Formal.Rewrite.StoreGraph.Inst.FillMemController1.memEnd_after_stores
#print axioms Formal.Rewrite.StoreGraph.Inst.IfConvertMemController2.hw
#print axioms Formal.Rewrite.StoreGraph.Inst.IfConvertMemController2.memEnd_after_stores
#print axioms Formal.Rewrite.StoreGraph.Inst.ImageResizeMemController1.hw
#print axioms Formal.Rewrite.StoreGraph.Inst.ImageResizeMemController1.exitjoin_after_stores
#print axioms Formal.Rewrite.StoreGraph.Inst.LoopPathMemController3.hw
#print axioms Formal.Rewrite.StoreGraph.Inst.LoopPathMemController3.memEnd_after_stores
#print axioms Formal.Rewrite.StoreGraph.Inst.MulExampleMemController1.hw
#print axioms Formal.Rewrite.StoreGraph.Inst.MulExampleMemController1.memEnd_after_stores
#print axioms Formal.Rewrite.StoreGraph.Inst.NestedLoopMemController3.hw
#print axioms Formal.Rewrite.StoreGraph.Inst.NestedLoopMemController3.exitjoin_after_stores
#print axioms Formal.Rewrite.StoreGraph.Inst.ShareTest2MemController1.hw
#print axioms Formal.Rewrite.StoreGraph.Inst.ShareTest2MemController1.memEnd_after_stores
#print axioms Formal.Rewrite.StoreGraph.Inst.SingleLoopMemController3.hw
#print axioms Formal.Rewrite.StoreGraph.Inst.SingleLoopMemController3.memEnd_after_stores
#print axioms Formal.Rewrite.StoreGraph.Inst.TestFlattenArrayMemController2.hw
#print axioms Formal.Rewrite.StoreGraph.Inst.TestFlattenArrayMemController2.exitjoin_after_stores
#print axioms Formal.Rewrite.StoreGraph.Inst.TestMemory1MemController1.hw
#print axioms Formal.Rewrite.StoreGraph.Inst.TestMemory1MemController1.memEnd_after_stores
#print axioms Formal.Rewrite.StoreGraph.Inst.TestMemory2MemController1.hw
#print axioms Formal.Rewrite.StoreGraph.Inst.TestMemory2MemController1.memEnd_after_stores
#print axioms Formal.Rewrite.StoreGraph.Inst.TestStdintMemController1.hw
#print axioms Formal.Rewrite.StoreGraph.Inst.TestStdintMemController1.memEnd_after_stores
#print axioms Formal.Rewrite.StoreGraph.Inst.VectorRescaleMemController1.hw
#print axioms Formal.Rewrite.StoreGraph.Inst.VectorRescaleMemController1.memEnd_after_stores
