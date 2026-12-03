#!/bin/bash
source /mnt/d/Mtysi_Yashkoldina/MTUSI_Projects/python_lab_08/run/lib.sh
cd ~/linux_lab
run 'echo "Linux laboratory project" > README.txt'
run 'echo "Second line" >> README.txt'
run cat README.txt
run less -FX README.txt
run 'echo "Overwritten" > README.txt'
run cat README.txt
run 'echo "Linux laboratory project" > README.txt'
run 'echo "Second line" >> README.txt'
run cat README.txt
