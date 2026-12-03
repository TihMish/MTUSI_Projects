#!/bin/bash
source /mnt/d/Mtysi_Yashkoldina/MTUSI_Projects/python_lab_08/run/lib.sh
run 'ls ~'
run 'mkdir -p ~/server_project/{config,data,logs,scripts,backup}'
run 'cd ~/server_project'
run 'printf "host=127.0.0.1\nport=8080\ndebug=false\n" > config/server.conf'
run cat config/server.conf
run 'printf "INFO Server started\nWARNING Disk usage 85%%\nERROR Database timeout\nINFO Request handled\nERROR Port 8080 is busy\nWARNING Slow response\nINFO Server stopped\n" > logs/server.log'
run cat logs/server.log
run 'grep "ERROR" logs/server.log'
run 'grep "ERROR" logs/server.log | wc -l'
