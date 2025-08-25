#!/bin/bash

if [[ ! -z $SUDO_USER ]]; then
  echo 'Do not run this script with sudo. Please try again.'
  exit 1
fi

# Create Mount Points for drives
sudo mkdir -p /mnt/Name1
sudo mkdir -p /mnt/Name2

CRUID=$(id -u)

# Mount the drives in fstab
sudo tee -a /etc/fstab << EOF
//storage.domain.com/disk1 /mnt/disk1 cifs credentials=/var/home/localuser/.smbcredentials,iocharset=utf8,multiuser,vers=3.0,cruid=$CRUID,sec=krb5i,noauto,x-systemd.automount 0 0
//storage.domain.com/disk2 /mnt/disk2 cifs credentials=/var/home/localuser/.smbcredentials,iocharset=utf8,multiuser,vers=3.0,cruid=$CRUID,sec=krb5i,noauto,x-systemd.automount 0 0
EOF

finished="
    ###############################
    #   CONFIGURATION COMPLETE    #
    # --------------------------- #
    # RUN THE FOLLOWING TO REBOOT #
    # --------------------------- #
    #     systemctl reboot        #
    ###############################"
echo "$finished"
