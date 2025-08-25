#!/bin/bash

if [[ ! -z $SUDO_USER ]]; then
  echo 'Do not run this script with sudo. Please try again.'
  exit 1
fi

eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)"

echo "Setting up Domain Credentials"
read -p "Enter full Domain Username (including @co.champaign.il.us): " username
read -s -p "Enter Domain Password: " password

cat <<EOF > $HOME/.smbcredentials
username=$username
password=$password
EOF

sudo chown root $HOME/.smbcredentials
sudo chmod 600 $HOME/.smbcredentials

if [ -f "$HOME/.smbcredentials" ]; then
    echo "Credentials file created successfully"
    echo "File permissions set to read/write for owner only"
    echo "$message"
else
    echo "Error: Failed to create credentials file"
    exit 1
fi

echo "Installing User Programs..."
    flatpak install flathub com.brave.Browser -y --system
    flatpak install flathub com.github.IsmaelMartinez.teams_for_linux -y --system
    flatpak install flathub org.localsend.localsend_app -y --system
    flatpak install flathub org.keepassxc.KeePassXC -y --system
    flatpak install flathub org.libreoffice.LibreOffice -y --system
    flatpak install flathub dev.zed.Zed -y --system
    flatpak install flathub io.qt.QtCreator -y --system
    flatpak install flathub com.jeffser.Alpaca -y --system
    flatpak install flathub com.github.tchx84.Flatseal -y --system
    flatpak install flathub com.belmoussaoui.Decoder -y --system

echo "Installing CLI tools"
    brew install skaffold
    brew install yarn
    brew install rsync
    brew install hugo

echo "Full System Upgrade..."
    ujust update
    ujust upgrade

echo "Layering VPN..."
    sudo rpm-ostree install https://software.sonicwall.com/NetExtender/NetExtender.Linux-10.2.850-1.x86.64.rpm -y

complete="
    ###############################
    #   INSTALLATIONS COMPLETE    #
    # --------------------------- #
    # RUN THE FOLLOWING TO REBOOT #
    # --------------------------- #
    #     systemctl reboot        #
    ###############################"
echo "$complete"
