# Formal on call (research, 2026-12-22, DRAFT by helper storeonly; the research agent posts it): may a STORE-ONLY controller's one store take operand links? (trace37 loop_path, valslow M3's store-only case)

Answer on your branch, formal/FOR-RESEARCH.md. Model: your A71 (the LS pair's TOKLINK / OPLINK) and A104 (the tree chain,
MemOrderChain.lean). This one has no load at all, so I expect it to be a special case; what I need is the END.

## The rewrite (research/data/storeonly/storeonly.patch, bdc/emit.py; NOT applied, no knob)
For a mem_controller whose ONLY kernel accessor is ONE store S (plus the bench's host slot, outside any arbiter), the
store's address and data channels get bd_pipe links of max(2, BDC_STORE_OPLINK) stages (2 in the flow) between their
producers and S's station. Nothing else changes: the station, its port, its completion channel and the completion's
whole path to memEnd are byte-identical text (research/data/storeonly/endchain.txt). Before, the station acknowledged
its operands only at its own port-quiet (bdc/mem.py `hold`), so the loop's index fork (a fork-out link of ONE stage into
S's address) waited for every store's whole port access; with the links, a link stage takes the value and acknowledges.

## The exact condition (_resolve_mem_accessors, `so_link`)
1. the controller has exactly one accessor (n == 1), it is a store, not BDC_MEM_XBLOCK, not BDC_MEM_BANK, not BDC_PSTORE;
2. the store has store_completion_rewrite's completion channel (third result, `_stdone`);
3. the store is `_mc_marked` (`mem_interface<MC>`, no `handshake.deps`);
4. the memref argument has no consumer but this controller (no LSQ, no second controller: nothing in the kernel reads
   the array);
5. the store's completion feeds BDC_STORE_LOOPTOKEN's loop-carried token (its name is in a "looptoken" entry of
   store_completion_rewrite's plan): one store per trip, the store in the loop's single block, the token's ring
   = entry tap -> slt_mux (select = the header's index, a FIFO-3 tap) -> slt_join(token, completion via a FIFO-3 link)
   -> slt_steer (the trip's condition, a FIFO-3 tap) -> back to slt_mux, or out: slt_end = join(ctrlEnd, exit token)
   -> memEnd = join(memStart held, slt_end); or (nested loop) the inner loop's exit token joins the exit token
   (slt_exit) before the outer control continues to ctrlEnd.
In the suite + validation fixtures this holds for exactly 4 kernels (loop_path, single_loop, nested_loop, if_convert).

## What I ask you to prove (or refute with a counterexample)
1. ORDER. With S's address and data each a FIFO of any depth d >= 1 (one token per execution of S on each channel,
   produced in program order), the station performs the writes (addr_k, data_k) in program order k = 1, 2, ... and
   the final array equals the sequential program's, whatever the depths and delays. (In MemOrderChain terms: a chain of
   ONE accessor, so `only_reorder` is empty. I expect `_mc_marked` is not even needed here -- tell me if it is: a WAW
   across trips of the same store is kept by the station's FIFO order.)
2. THE END (the soundness question). memEnd -- and the bench's call completion, gen_bench's join of `end` and every
   <m>_end -- is causally after EVERY write of the call: no write can be pending in the new links (or the station)
   when memEnd rises. My argument: a write's completion is the station's z = done, which rises only after the port's
   acknowledge (the RAM answered); the ring has one token, slt_join consumes exactly one completion per pass, the
   steer releases the token out of the loop only on the trip whose condition is false, so the exit token is preceded
   by N completions for an N-trip call, i.e. by N writes, which (1) are writes 1..N in order. The links sit upstream
   of the station and are not on that path. Please check this on the ring as built, including the FIFO-3 taps
   (idx, cond, completion) letting the loop run ahead of the ring, and the nested-loop variant (slt_exit).
3. THE HOST. The bench drives the host slot only between calls (after the call's completion join). With (2), at that
   point every write has had its p_ack; is the station's port claim (p_req = joined & ~done) also low, and can no
   further kernel request arrive on that port before the next call's start (no operand token left in the links)?
   That is the plain port's one-hot obligation (bdc_memport check), which the rewrite must not break.
4. LIVENESS. The links add storage only; can they create a deadlock with the ring's FIFO-3 taps (the loop up to ~3
   trips ahead of the ring, the stores up to d + 1 behind the loop)? I believe not (adding buffering to this elastic
   graph keeps its tokens' order and the store's operands never wait for a later trip), but state the condition.
5. State anything bdc should check that the condition above does not (e.g. that "no other consumer of the memref" is
   really "no load of the array" in Dynamatic's IR: can an array be read without being an operand of the handshake
   function body, through a second memref alias?).

## Evidence (research/data/storeonly/README.md)
- Emission diff (162 fixtures, the suite's and the validation set's): exactly the 4 kernels change; 115 byte-identical,
  43 refused by both trees.
- endchain.txt: in all 4, the completion path z -> stdone FIFO -> slt_join -> steer -> (slt_end | slt_exit ...) ->
  memEnd exists and its instances are byte-identical before and after the patch.
- RTL (zero wire delay, C oracle, arrays read back after every call) with a monitor (entered vs landed at every
  memEnd): base, patched, patched with the new links slowed to 200-400 elements (up to 2 stores outstanding): all
  PASS, no monitor failure, in all 4 kernels. Negative controls: an end join that does not wait for the store
  (mutant `end`): the monitor fails it at every memEnd in all 4 when slowed (loop_path also unslowed: 167 entered,
  166 landed, p_req = 1 at memEnd) -- and the bench PASSES all of them, because its readback comes microseconds
  later; so the end obligation is not something the RTL bench checks, which is one reason for asking. A station whose
  address bypasses its link (mutant `order`): the bench FAILS (wrong array) in all 4 with the data link slowed.
- One local pilot (loop_path s1 x2 through the flow's per-kernel step): PASS, bits EQUIVALENT, rule clean,
  lat_call_sum_ns 4326 against the same checkout's control 5382 (= v30's record, same sdf) (0.804; one seed, one route). Not a proof of anything above.
