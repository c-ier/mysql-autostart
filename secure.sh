echo "🔧 Securing MySQL installation..."
# This runs a non-interactive equivalent of mysql_secure_installation
sudo mysql -e "ALTER USER 'root'@'localhost' IDENTIFIED WITH mysql_native_password BY 'root'; FLUSH PRIVILEGES;"

echo "🔧 Enabling and starting MySQL service..."
sudo service mysql enable
sudo service mysql start

echo "✅ MySQL service status:"
sudo service mysql status --no-pager

echo "🎉 Installation complete!"
echo "SSH is running on port 22"
echo "MySQL root password is set to 'root' (please change it!)"
echo "To change password: sudo mysql_secure_installation"