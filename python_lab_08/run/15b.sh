#!/bin/bash
source /mnt/d/Mtysi_Yashkoldina/MTUSI_Projects/python_lab_08/run/lib.sh
W=/mnt/d/Mtysi_Yashkoldina/MTUSI_Projects/python_lab_08
cd ~/server_project
run "cat $W/scripts/status.sh > scripts/status.sh"
run cat scripts/status.sh
run ls -l scripts/status.sh
run chmod +x scripts/status.sh
run ./scripts/status.sh
run cp config/server.conf backup/
run ls backup
