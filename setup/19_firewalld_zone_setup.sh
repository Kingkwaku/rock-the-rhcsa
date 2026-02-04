#!/bin/bash

# Ensure firewalld is installed
sudo dnf install -y firewalld

# Start and enable firewalld
sudo systemctl enable --now firewalld

# Set default zone to public (student must change to home)
sudo firewall-cmd --set-default-zone=public

# Remove eth0 from home zone if present (student must add it)
sudo firewall-cmd --zone=home --remove-interface=eth0 2>/dev/null || true

# Ensure eth0 is in public zone
sudo firewall-cmd --zone=public --add-interface=eth0 2>/dev/null || true

echo "Setup complete!"

