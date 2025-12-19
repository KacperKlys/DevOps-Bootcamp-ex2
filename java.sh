#!/bin/bash

# Script to install latest java version

exp_java_ver="11"

java_out=$(java --version 2>/dev/null)  
res=$?


if [ "$res" -ne 0 ]
then
  echo "Java is not installed"
  echo "Installing..."
  sudo apt update
  sudo apt install default-jdk -y
  java_out=$(java --version 2>/dev/null)
  res=$?
  if [ "$res" -ne 0 ]
  then
    echo "Did not manage to install java"
    exit 1
  else
    echo "Java installed successfully"
    echo "$java_out"
    exit 0
  fi
else
  echo "Java is installed, checking version ...."
  java_ver=$(echo "$java_out" | awk -F ' ' '/openjdk/ {print $2}' | cut -d. -f1) 
  if [ "$java_ver" -gt "$exp_java_ver" ]
  then
    echo "Installed java version is higher than $exp_java_ver"
    exit 0
  else
    echo "Java version is $java_ver, installing newest"
    echo "Installing..."
    sudo apt update
    sudo apt remove --purge openjdk-* -y
    sudo apt install default-jdk -y
    java_out=$(java --version 2>/dev/null)
    res=$?
    if [ "$res" -ne 0 ]
    then
      echo "Did not manage to install java"
      exit 1
    else
      echo "Java installed successfully"
      echo "$java_out"
      exit 0
    fi
  fi
fi
