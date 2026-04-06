#!/bin/bash

# Update
apt update -y

# Install Python + pip
apt install -y python3 python3-pip python3-venv

# Install Node.js 20
curl -fsSL https://deb.nodesource.com/setup_20.x | bash -
apt install -y nodejs

# Install Git
apt install -y git

# Clone your repo (CHANGE THIS)
cd /home/ubuntu
git clone https://github.com/nk1102/Docker-Test
cd Docker-Test

# ---------------- BACKEND ----------------
cd backend

python3 -m venv venv
source venv/bin/activate
pip install -r requirements.txt


nohup python app.py > flask.log 2>&1 &

# ---------------- FRONTEND ----------------
cd ../frontend

npm install


nohup node server.js > node.log 2>&1 &