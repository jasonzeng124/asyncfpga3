#!/usr/bin/env python3
# PS_MON_GEN wrapper: cov34 monitor on prime's class-A crossing: ucond_br15's race rows (cond A3 vs req A1, both halves) and the latch feeding the condition
import sys
sys.path.insert(0, '/tmp/bot/tmp/cov34/scripts')
import latmon_gen
latmon_gen.main(sys.argv[1:4], ['bridge_i.udut.ulink_n43__0_folink', 'cell=bridge_i.udut.ucond_br15.u$LUT6:A1:A3', 'cell=bridge_i.udut.ucond_br15.u$LUT5:A1:A3'])
