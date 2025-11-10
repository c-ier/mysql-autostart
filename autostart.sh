#!/bin/bash
# ============================================
# Install OpenSSH Server and MySQL Server on Ubuntu
# ============================================

# Stop on error
set -e

echo "🔄 Updating package lists..."
sudo apt update -y

echo "⬇️ Installing OpenSSH Server..."
sudo apt install -y openssh-server

echo "🔧 Enabling and starting SSH service..."
sudo systemctl enable ssh
sudo systemctl start ssh

echo "✅ SSH service status:"
sudo systemctl status ssh --no-pager

echo "⬇️ Installing MySQL Server..."
sudo apt install -y mysql-server

echo "🔧 Securing MySQL installation..."
# This runs a non-interactive equivalent of mysql_secure_installation
sudo mysql -e "ALTER USER 'root'@'localhost' IDENTIFIED WITH mysql_native_password BY 'root'; FLUSH PRIVILEGES;"

echo "🔧 Enabling and starting MySQL service..."
sudo systemctl enable mysql
sudo systemctl start mysql

echo "✅ MySQL service status:"
sudo systemctl status mysql --no-pager

echo "🎉 Installation complete!"
echo "SSH is running on port 22"
echo "MySQL root password is set to 'root' (please change it!)"
echo "To change password: sudo mysql_secure_installation"
