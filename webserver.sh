#!/bin/bash
# Force non-interactive mode so the script doesn't hang
export DEBIAN_FRONTEND=noninteractive

# 1. Install Stack with "Auto-Yes" to everything
apt-get update
apt-get install -y -o Dpkg::Options::="--force-confdef" -o Dpkg::Options::="--force-confold" nginx php8.3-fpm php8.3-mysql mysql-client

# 2. Create the Diagnostic App
cat <<EOF > /var/www/html/index.php
<?php
ini_set('display_errors', 1);
error_reporting(E_ALL);

\$host = '${db_internal_ip}'; 
\$user = 'root';
\$pass = ''; 
\$db   = 'bta_db';

\$conn = new mysqli(\$host, \$user, \$pass, \$db);

if (\$conn->connect_error) {
    echo "<h1>Database Connecting...</h1>";
    echo "<p>Error: " . \$conn->connect_error . "</p>";
    exit; 
}
?>
<h1>Bruno Tech Academy: Success!</h1>
<p>Connected to DB at: ${db_internal_ip}</p>
<form method="post">
  Name: <input type="text" name="user_name" required>
  <input type="submit" value="Save to DB">
</form>
EOF

# 3. Configure Nginx
cat <<EOF > /etc/nginx/sites-available/default
server {
    listen 80;
    root /var/www/html;
    index index.php;
    location ~ \.php$ {
        include snippets/fastcgi-php.conf;
        fastcgi_pass unix:/var/run/php/php8.3-fpm.sock;
    }
}
EOF

# 4. Cleanup and Start
rm -f /var/www/html/index.html
chown -R www-data:www-data /var/www/html/
systemctl restart php8.3-fpm
systemctl restart nginx