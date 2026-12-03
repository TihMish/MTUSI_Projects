#!/bin/bash
source /mnt/d/Mtysi_Yashkoldina/MTUSI_Projects/python_lab_08/run/lib.sh
cd ~/linux_lab
run 'printf "INFO Application started\nERROR Cannot open configuration\nINFO Application stopped\nERROR Connection failed\n" > logs/app.log'
run cat logs/app.log
run 'grep "ERROR" logs/app.log'
run 'grep "ERROR" logs/app.log | wc -l'
