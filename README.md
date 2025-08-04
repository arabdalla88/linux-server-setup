#1-Linux Server Setup Automation (Debian + Nginx)

This is a Bash script to automate the setup of a fresh Debian-based server.

## 📦 Features

- Update and upgrade system packages
- Create a new user with `sudo` privileges
- Install and enable **Nginx** web server
- Log all actions into `logs/setup.log`

---

## ⚙️ Requirements

- Debian-based system (e.g. Debian 11/12)
- sudo privileges

---

## 🚀 How to Use

1. Clone the repo:
```bash
git clone https://github.com/YOUR_USERNAME/linux-server-setup.git
cd linux-server-setup


#2-Make the script executable:

chmod +x install.sh


#3-Run the script:

./install.sh


#4-Follow the prompts (e.g., enter new username).


## 🗒️ Output

-After running, Nginx will be installed and running.

-A new user will be created with sudo access.

-All logs will be saved in logs/setup.log.



## 🔐 Notes

-Always avoid working as root user directly.

-Use the created user for daily operations and use sudo when needed.

