#!/bin/bash

CODE_DIR="$HOME/Code"
if [ ! -d "$CODE_DIR" ]; then
    exit 1
fi

for dir in "$CODE_DIR"/*/; do
    dir_name=$(basename "$dir")
    tmux has-session -t "$dir_name" 2>/dev/null
    if [ $? != 0 ]; then
        tmux new-session -d -s "$dir_name" -c "$dir"
    fi
done
