#!/bin/bash

session=$(tmux ls | cut -f 1 -d ":" | fzf --color=light)
tmux switch-client -t $session
