# Setup UFW Firewall
sudo apt update
sudo apt install -y ufw
sudo ufw default deny incoming
sudo ufw default allow outgoing
sudo ufw allow ssh
sudo ufw enable
sudo ufw status verbose

# Allow common ports
sudo ufw allow 80/tcp    # HTTP
sudo ufw allow 443/tcp   # HTTPS
sudo ufw allow 22/tcp    # SSH
sudo ufw allow 53/udp    # DNS
sudo ufw allow 3000/tcp  # Frontend port
sudo ufw allow 8080/tcp  # Backend port
sudo ufw allow 8000/tcp  # Backend port
sudo ufw allow 5050/tcp  # PGAdmin

# Allow Docker traffic through UFW
sudo ufw allow in on docker0
sudo ufw allow out on docker0
sudo ufw reload

# Verify UFW status
sudo ufw status numbered

# Note: If you are using Docker, ensure that UFW rules are compatible with Docker's networking