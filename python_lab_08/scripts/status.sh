#!/bin/bash

cd ~/server_project || exit 1

echo "Проект: $(pwd)"
echo "Дата: $(date '+%d.%m.%Y %H:%M')"
echo "Строк в журнале: $(wc -l < logs/server.log)"
echo "Ошибок (ERROR): $(grep ERROR logs/server.log | wc -l)"
echo "Предупреждений (WARNING): $(grep WARNING logs/server.log | wc -l)"
