#!/bin/bash

NODE_USR=myuser

# create log directory
read -p "Type log directory:  " logdir
if [ -d $logdir ]
then
  echo "logdir already exists"
else
  sudo mkdir -p $logdir
  echo "A new directory $logdir has been created"
fi

# create user for node js server
sudo useradd $NODE_USR -m
sudo chown $NODE_USR -R $logdir

sudo apt update
# install tools
sudo apt install -y nodejs npm wget net-tools
# install npm
npm_version=$(npm -v)
node_version=$(node -v)

echo "##########################"
echo "##########################"

echo "NPM installed version $npm_version"
echo "Node JS installed version $node_version"

echo "##########################"
echo "##########################"

# download artifact
sudo runuser -l $NODE_USR -c "wget https://node-envvars-artifact.s3.eu-west-2.amazonaws.com/bootcamp-node-envvars-project-1.0.0.tgz"
sudo runuser -l $NODE_USR -c "tar -xvf bootcamp-node-envvars-project-1.0.0.tgz"

sudo runuser -l $NODE_USR -c "export APP_ENV=dev &&
	export DB_USER=myuser &&
	export DB_PWD=mysecret &&
	export LOG_DIR=$logdir &&
	cd package &&
	npm install &&
	node server.js &"

sleep 15
echo "##########################"
echo "##########################"

# check process
sudo ps aux | grep node | grep $NODE_USR

# check port
sudo netstat -lntp | grep :3000
