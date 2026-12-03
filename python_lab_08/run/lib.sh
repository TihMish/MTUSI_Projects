#!/bin/bash
# Печатает приглашение как в терминале и выполняет команду.
command_not_found_handle() {
    if [ -x /usr/lib/command-not-found ]; then
        /usr/lib/command-not-found -- "$1"
    else
        echo "$1: command not found" >&2
    fi
    return 127
}
run() {
    local p="${PWD/#$HOME/\~}"
    printf '\e[1;32m%s@%s\e[0m:\e[1;34m%s\e[0m$ %s\n' \
        "$USER" "$(hostname)" "$p" "$*"
    eval "$*" 2> >(sed -u 's/^.*lib\.sh: line [0-9]*: /bash: /' >&2)
    sleep 0.15
}
clear
