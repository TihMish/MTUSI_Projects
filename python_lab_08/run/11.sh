#!/bin/bash
source /mnt/d/Mtysi_Yashkoldina/MTUSI_Projects/python_lab_08/run/lib.sh
run 'sleep 300 &'
sleep 0.3
run ps
run 'ps aux | grep sleep'
pid=$(pgrep -n -x sleep)
run kill $pid
sleep 0.3
run 'ps aux | grep sleep'
