#!/bin/bash


CONTENT=$1

while read -r line; do
  REPO=$(git clone "https://github.com/CSE2307SP26/$line.git" -q)
  cd $line
  git checkout cipher -q
  git checkout $(git rev-list -1  --before="2026-02-12 10:00:00" "cipher") -q
  if [[ -f "Cipher.java" ]]
    then
    javac Cipher.java
    java Cipher > /dev/null
    if [[ -f "output.txt" ]]
      then
      if [[ $(diff output.txt ../$1 -q) == "" ]]
        then 
        echo "$line 1"
      else
        echo "$line 0"
      fi
    else
      echo "$line 0"
    fi
  else echo "$line 0"
  fi
  cd ../	
done

