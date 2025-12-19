#!/bin/bash

# not sorted
#ps aux | grep $USER

# sorted by cpu
#ps aux --sort +%cpu | grep $USER


# sorted by memory usage
#ps aux --sort +%rss | grep $USER




read -p "How do you want sort processes CPU/MEM:   " key
read -p "How many process you want to display [1-100]:   " proc_num
if [ "$key" = "CPU" ]
then
  sort_key="+%cpu"  
elif [ "$key" = "MEM" ]
then
  sort_key="+rss"  
else
  echo "Wrong sort key"
  exit 1
fi
if [ "$proc_num" -ge 1 ] && [ "$proc_num" -le 100 ]
then
  ps aux --sort $sort_key | grep $USER | head -n $proc_num
else
  echo "Wrong number of process"
  exit 1
fi

