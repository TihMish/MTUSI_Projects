# ЛР8. Основы Linux — команды по заданиям

Выполняется в Ubuntu (WSL2). Всё делаем в одном терминале по порядку.
После каждого блока — скриншот терминала.

## Задание 1. Информация о системе

```bash
whoami
hostname
uname -r
cat /etc/os-release
pwd
```

## Задание 2. Навигация

```bash
cd ~
pwd
ls
ls -la
cd /etc        # абсолютный путь (от корня /)
pwd
cd ..          # на уровень выше -> /
pwd
cd home        # относительный путь (от текущего каталога)
pwd
cd ~           # домашний каталог
pwd
cd .           # текущий каталог, ничего не меняется
pwd
```

## Задание 3. Структура проекта

```bash
mkdir -p ~/linux_lab/{data,logs,scripts}
touch ~/linux_lab/README.txt
cd ~/linux_lab
ls -la
```

## Задание 4. Текстовый файл, > и >>

```bash
echo "Linux laboratory project" > README.txt
echo "Second line" >> README.txt
cat README.txt
less README.txt          # выход — q
echo "Overwritten" > README.txt
cat README.txt           # > перезаписал файл
echo "Linux laboratory project" > README.txt
echo "Second line" >> README.txt
cat README.txt           # вернули обе строки
```

## Задание 5. Копирование, перемещение, удаление

```bash
echo "notes" > notes.txt
echo "temp" > temp.txt
ls
cp notes.txt notes_copy.txt
ls
mv notes_copy.txt notes_old.txt
ls
mv notes.txt data/
ls data
mv temp.txt logs/
ls logs
mv logs/temp.txt scripts/
ls scripts
rm notes_old.txt scripts/temp.txt
ls -R
```

## Задание 6. Журнал и grep | wc

```bash
printf "INFO Application started\nERROR Cannot open configuration\nINFO Application stopped\nERROR Connection failed\n" > logs/app.log
cat logs/app.log
grep "ERROR" logs/app.log
grep "ERROR" logs/app.log | wc -l
```

## Задание 7. Поиск файлов

```bash
touch scripts/main.py scripts/utils.py data/info.txt logs/debug.log
find . -name "*.py"
find . -name "*.txt"
find . -name "*.log"
```

## Задание 8. Bash-скрипт

```bash
printf '#!/bin/bash\n\necho "Hello from Linux"\n' > scripts/hello.sh
cat scripts/hello.sh
./scripts/hello.sh            # Permission denied
ls -l scripts/hello.sh
chmod u+x scripts/hello.sh
./scripts/hello.sh            # Hello from Linux
```

## Задание 9. Права доступа

```bash
ls -l scripts/hello.sh        # -rwxr--r-- (после u+x)
chmod 754 scripts/hello.sh
ls -l scripts/hello.sh        # -rwxr-xr--
```

754: владелец rwx (7), группа r-x (5), остальные r-- (4).

## Задание 10. Пользователь и группы

```bash
whoami
id
```

## Задание 11. Процессы

```bash
sleep 300 &
ps
ps aux | grep sleep
kill <PID>
ps aux | grep sleep           # остался только сам grep
```

## Задание 12. Состояние системы

```bash
df -h
free -h
```

## Задание 13. Пакеты (tree)

```bash
tree --version                # command not found
sudo apt update
sudo apt install tree
tree --version
tree ~/linux_lab
```

## Задание 14. apt и pip

Только текст в отчёте: `apt` ставит системные программы (tree) для всей ОС
из репозиториев Ubuntu, `pip` ставит Python-библиотеки (ruff, pytest, PyQt6)
в выбранное окружение, например в `.venv`.

## Задание 15. Самостоятельная работа: ~/server_project

```bash
# исходное состояние
ls ~

# 1. структура
mkdir -p ~/server_project/{config,data,logs,scripts,backup}
cd ~/server_project

# 2. конфигурационный файл
printf "host=127.0.0.1\nport=8080\ndebug=false\n" > config/server.conf
cat config/server.conf

# 3. журнал с INFO, WARNING, ERROR
printf "INFO Server started\nWARNING Disk usage 85%%\nERROR Database timeout\nINFO Request handled\nERROR Port 8080 is busy\nWARNING Slow response\nINFO Server stopped\n" > logs/server.log
cat logs/server.log

# 4. все строки ERROR
grep "ERROR" logs/server.log

# 5. количество ERROR через конвейер
grep "ERROR" logs/server.log | wc -l

# 6. bash-скрипт (текст — в scripts/status.sh этой папки)
nano scripts/status.sh
cat scripts/status.sh

# 7. сделать исполняемым и запустить
chmod +x scripts/status.sh
./scripts/status.sh

# 8. копия конфигурации в backup
cp config/server.conf backup/
ls backup

# 9. все .log внутри проекта
find . -name "*.log"

# 10. итоговая структура
tree ~/server_project

# 11. текущие права скрипта
ls -l scripts/status.sh

# 12. владелец rwx, группа и остальные r-x
chmod 755 scripts/status.sh
ls -l scripts/status.sh
```
