#!/usr/bin/env python3
# PS_MON_GEN wrapper: cov34 latch monitor on ns_search's crossing latch (the class B S row's latch)
import sys
sys.path.insert(0, '/tmp/bot/tmp/cov34/scripts')
import latmon_gen
latmon_gen.main(sys.argv[1:4], 'bridge_i.udut.ulink_n_trueResult_10.many.stage[0].u'.split(','))
