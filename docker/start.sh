#!/bin/bash

# Set hostname for Flag 4
hostname flag-os-detection-is-cool
echo "flag-os-detection-is-cool" > /etc/hostname

# Initialize iptables and set default policies
iptables -F
iptables -X
iptables -t nat -F
iptables -t nat -X
iptables -t mangle -F
iptables -t mangle -X

# Allow loopback traffic
iptables -A INPUT -i lo -j ACCEPT
iptables -A OUTPUT -o lo -j ACCEPT

# Allow established and related connections
iptables -A INPUT -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT

# Allow incoming connections on specific ports (but not SSH initially)
iptables -A INPUT -p tcp --dport 13337 -j ACCEPT  # Flag 1 - socat banner
iptables -A INPUT -p tcp --dport 21 -j ACCEPT     # Flag 2 - FTP
iptables -A INPUT -p tcp --dport 31337 -j ACCEPT  # Flag 3 - Web server

# Block SSH by default (Flag 5 - will be opened by knockd)
iptables -A INPUT -p tcp --dport 22 -j DROP

# Allow knockd ports (for the knocking sequence)
iptables -A INPUT -p tcp --dport 1001 -j ACCEPT
iptables -A INPUT -p tcp --dport 1002 -j ACCEPT
iptables -A INPUT -p tcp --dport 1003 -j ACCEPT
iptables -A INPUT -p tcp --dport 3001 -j ACCEPT
iptables -A INPUT -p tcp --dport 3002 -j ACCEPT
iptables -A INPUT -p tcp --dport 3003 -j ACCEPT

# Set default policy to drop
iptables -P INPUT DROP
iptables -P FORWARD DROP
iptables -P OUTPUT ACCEPT

echo "=== Starting CTF Services ==="

# Start SSH service (but it's blocked by iptables initially)
echo "Starting SSH service..."
service ssh start

# Start FTP service (Flag 2)
echo "Starting FTP service..."
mkdir -p /var/run/vsftpd/empty
service vsftpd start

# Start knockd (Flag 5)
echo "Starting knockd..."
knockd -d

# Start the banner service (Flag 1)
echo "Starting banner service on port 13337..."
socat TCP-LISTEN:13337,reuseaddr,fork EXEC:'echo "flag{nmap_banner_grab}"' &

# Start the web server (Flag 3)
echo "Starting web server on port 31337..."
cd /var/www/html
python3 -m http.server 31337 &

echo "=== All services started ==="
echo "CTF Flags Summary:"
echo "Flag 1: Banner grab on port 13337"
echo "Flag 2: Anonymous FTP on port 21"
echo "Flag 3: Web server on port 31337"
echo "Flag 4: Hostname in OS detection"
echo "Flag 5: SSH after port knocking (1001,1002,1003)"
echo ""
echo "Container ready for CTF challenges!"

# Keep the container running
tail -f /dev/null
