#!/bin/bash

# Ensure the user "daffy" exists
if ! id "daffy" &>/dev/null; then
    echo "Creating user daffy..."
    sudo useradd daffy
fi

# Ensure home directory exists
sudo mkdir -p /home/daffy
sudo chown daffy:daffy /home/daffy

# Clear any existing umask settings for daffy
sudo sed -i '/^umask/d' /home/daffy/.bashrc 2>/dev/null || true
sudo sed -i '/^umask/d' /home/daffy/.bash_profile 2>/dev/null || true

# Set the umask to 077 (WRONG - gives files 600, dirs 700)
# Student must change to 022 for files 644, dirs 755
echo "umask 077" | sudo tee -a /home/daffy/.bashrc > /dev/null
echo "umask 077" | sudo tee -a /home/daffy/.bash_profile > /dev/null
sudo chown daffy:daffy /home/daffy/.bashrc /home/daffy/.bash_profile

# Also apply globally (with the wrong umask)
echo 'if [ "$(id -un)" == "daffy" ]; then umask 077; fi' | sudo tee /etc/profile.d/daffy_umask.sh > /dev/null
sudo chmod +x /etc/profile.d/daffy_umask.sh

echo "Setup complete!"
