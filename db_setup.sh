#!/bin/bash
export DEBIAN_FRONTEND=noninteractive

# 1. Install MariaDB
apt-get update
apt-get install -y mariadb-server

# 2. Start Service
systemctl start mariadb
systemctl enable mariadb

# 3. Create DB and Table
mysql -e "CREATE DATABASE IF NOT EXISTS bta_db;"
mysql -e "USE bta_db; CREATE TABLE IF NOT EXISTS test_table (id INT AUTO_INCREMENT PRIMARY KEY, name VARCHAR(255));"

# 4. THE FIX: Allow the Web Server to connect (Open the internal door)
sed -i 's/127.0.0.1/0.0.0.0/g' /etc/mysql/mariadb.conf.d/50-server.cnf

# 5. Restart to apply settings
systemctl restart mariadb

# 6. Grant Permissions
mysql -e "GRANT ALL PRIVILEGES ON bta_db.* TO 'root'@'%' IDENTIFIED BY '';"
mysql -e "FLUSH PRIVILEGES;"