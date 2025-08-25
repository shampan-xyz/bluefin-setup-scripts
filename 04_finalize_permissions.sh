#!/bin/bash

if [[ ! -z $SUDO_USER ]]; then
  echo 'Do not run this script with sudo. Please try again.'
  exit 1
fi

echo "Correcting Brew Permissions: "
sudo chown -R $(whoami) /home/linuxbrew/.linuxbrew/

echo "Adding subids"
sudo usermod --add-subuids 10000-75535 $USER
sudo usermod --add-subgids 10000-75535 $USER

echo "Making $USER an administrator..."
sudo usermod -aG wheel $USER
sudo usermod -aG docker $USER

message="
    ###############################
    #   CONFIGURATION COMPLETE    #
    # --------------------------- #
    # RUN THE FOLLOWING TO REBOOT #
    # --------------------------- #
    #     systemctl reboot        #
    ###############################"
echo "$message"
