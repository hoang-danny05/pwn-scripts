#!/bin/bash

# copies to hacker's directory

parent_path=$( cd "$(dirname "${BASH_SOURCE[0]}")" ; pwd -P )
cd "$parent_path"
REPO_ROOT=$(git rev-parse --show-toplevel)

if [ $# -eq 0 ]; then
  echo "[INFO] Not enough info entered, enter the file you want transferred to the server"
  #scp -r -i ../.ssh/key hacker@dojo.pwn.college:/challenge ..
elif [ $# -eq 1 ]; then
  scp -i "$REPO_ROOT/.ssh/key" "$REPO_ROOT/$1" hacker@dojo.pwn.college:/home/hacker 
elif [ $# -eq 2 ]; then
  scp -i "$REPO_ROOT/.ssh/key" "$REPO_ROOT/$1" hacker@dojo.pwn.college:$2
else
  echo "invalid amount of arguments. ($#)"
fi
