#!/bin/bash

session=$(tmux ls | cut -f 1 -d ":" | fzf)
tmux switch-client -t $session
