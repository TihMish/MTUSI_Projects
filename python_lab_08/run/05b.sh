#!/bin/bash
source /mnt/d/Mtysi_Yashkoldina/MTUSI_Projects/python_lab_08/run/lib.sh
cd ~/linux_lab
run mv notes.txt data/
run ls data
run mv temp.txt logs/
run ls logs
run mv logs/temp.txt scripts/
run ls scripts
run rm notes_old.txt scripts/temp.txt
run ls -R
