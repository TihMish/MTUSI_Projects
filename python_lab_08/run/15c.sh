#!/bin/bash
source /mnt/d/Mtysi_Yashkoldina/MTUSI_Projects/python_lab_08/run/lib.sh
cd ~/server_project
run 'find . -name "*.log"'
run 'tree ~/server_project'
run ls -l scripts/status.sh
run chmod 755 scripts/status.sh
run ls -l scripts/status.sh
