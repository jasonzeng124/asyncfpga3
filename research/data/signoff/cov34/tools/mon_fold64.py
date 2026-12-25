#!/usr/bin/env python3
# PS_MON_GEN wrapper: cov34 latch monitor on fold64's crossing latch(es)
import sys
sys.path.insert(0, '/tmp/bot/tmp/cov34/scripts')
import latmon_gen
latmon_gen.main(sys.argv[1:4], 'bridge_i.udut.ulink_n53__4.many.stage[0].u,bridge_i.udut.ulink_n53__4.many.stage[1].u'.split(','))
