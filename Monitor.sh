#!/bin/bash

cd /home/ayushpardeshi/FIM_project

if [ sha256sum -c baseline.txt > /dev/null 2>&1 ]; then
  exit 0

else
   #Alert the change
   echo "$(date) - ALERT - CHANGES DETECTED" >> fim_log.txt
fi
