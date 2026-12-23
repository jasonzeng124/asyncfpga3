#!/bin/bash
while ps -p 794197 > /dev/null; do sleep 10; done
cd /tmp/bot/tmp/genfast && scripts/bar_ours.sh bar_ours_list2.txt /tmp/bot/tmp/genfast/bar_ours
