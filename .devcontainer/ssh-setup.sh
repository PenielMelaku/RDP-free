#!/bin/bash
echo "🚀 Setting up SSH Proxy for Spotify..."

# Update system
sudo apt update && sudo apt upgrade -y

# Install SSH server
sudo apt install -y openssh-server squid

# Configure SSH
sudo mkdir -p /var/run/sshd
sudo sed -i 's/#Port 22/Port 22/g' /etc/ssh/sshd_config
sudo sed -i 's/#PasswordAuthentication yes/PasswordAuthentication yes/g' /etc/ssh/sshd_config
sudo sed -i 's/#PermitRootLogin prohibit-password/PermitRootLogin yes/g' /etc/ssh/sshd_config

# Set SSH password
echo "root:spotify123" | sudo chpasswd

# Configure Squid
sudo tee /etc/squid/squid.conf > /dev/null <<'EOF'
http_port 3128
http_access allow all
forwarded_for off
via off
dns_v4_first on
cache deny all
request_header_access All allow all
EOF

# Start services
sudo service ssh start
sudo service squid start

echo "✅ SSH Setup Complete!"
echo "🔑 SSH Username: root"
echo "🔑 SSH Password: spotify123"
echo "🌐 Squid Proxy: Port 3128"
