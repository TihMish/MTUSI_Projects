#!/bin/bash
source /mnt/d/Mtysi_Yashkoldina/MTUSI_Projects/python_lab_08/run/lib.sh
cd ~/linux_lab
run 'echo "notes" > notes.txt'
run 'echo "temp" > temp.txt'
run ls
run cp notes.txt notes_copy.txt
run ls
run mv notes_copy.txt notes_old.txt
run ls
