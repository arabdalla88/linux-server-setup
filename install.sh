#!/bin/bash

LOG_FILE="logs/setup.log"
exec > >(tee -a "$LOG_FILE") 2>&1

echo "🚀 Starting Debian Server Setup..."


# Step 1: Update system
echo "🔄 Updating packages..."
sudo apt update && sudo apt upgrade -y
echo "✅ Packages updated."


# Step 2: Create new user
read -p "👤 Enter username to create: " NEW_USER

if id "$NEW_USER" &>/dev/null; then
    echo "⚠️ User '$NEW_USER' already exists."
else
    echo "🔧 Creating user '$NEW_USER'..."
    sudo adduser "$NEW_USER"
    sudo usermod -aG sudo "$NEW_USER"
    echo "✅ User '$NEW_USER' created and added to sudo group."
fi


# Step 3: Install Nginx
echo "🌐 Installing Nginx web server..."
sudo apt install -y nginx
sudo systemctl enable nginx
sudo systemctl start nginx
echo "✅ Nginx installed and running."
