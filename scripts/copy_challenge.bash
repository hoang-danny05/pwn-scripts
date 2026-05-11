#!/bin/bash

# copies from hacker's directory
# change /challenge/cimg to the desired path

parent_path=$( cd "$(dirname "${BASH_SOURCE[0]}")" ; pwd -P )
cd "$parent_path"

if [ $# -eq 0 ]; then
  echo "[INFO] Copying entire challenge directory"
  scp -r -i ../.ssh/key hacker@dojo.pwn.college:/challenge ..
elif [ $# -eq 1 ]; then
  echo "got one arg"
  scp -i ../.ssh/key hacker@dojo.pwn.college:/challenge/cimg ./$1
elif [ $# -eq 2 ]; then
  scp -i ../.ssh/key hacker@dojo.pwn.college:$1 ./$2
else
  echo "invalid amount of arguments. ($#)"
fi

# # old stuff
# if [ $# -eq 0 ]; then
#   echo "got zero args"
#   scp -i ../key hacker@dojo.pwn.college:/challenge/cimg ./cimg_default
# elif [ $# -eq 1 ]; then
#   echo "got one arg"
#   scp -i ../key hacker@dojo.pwn.college:/challenge/cimg ./$1
# elif [ $# -eq 2 ]; then
#   scp -i ../key hacker@dojo.pwn.college:$1 ./$2
# else
#   echo "invalid amount of arguments. ($#)"
# fi
