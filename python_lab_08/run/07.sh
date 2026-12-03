#!/bin/bash
source /mnt/d/Mtysi_Yashkoldina/MTUSI_Projects/python_lab_08/run/lib.sh
cd ~/linux_lab
run touch scripts/main.py scripts/utils.py data/info.txt logs/debug.log
run 'find . -name "*.py"'
run 'find . -name "*.txt"'
run 'find . -name "*.log"'
