#!/bin/bash

if [[ -z $SUDO_USER ]]; then
  echo 'This script must be run with sudo. Please try again.'
  exit 1
fi

read -p "Enter the Tag on your laptop lid:" laptopname
hostname $laptopname

read -p "Enter your domain username (do NOT include @<domain-name>):" domainuser

echo 'Joining Realm...'
realm join --verbose --user=<admin user> <domain-name>

sed -i 's/ldap_id_mapping = False/ldap_id_mapping = True/g' /etc/sssd/sssd.conf
sed -i 's|fallback_homedir = /home/%d/%u|fallback_homedir = /home/%u@%d|g' /etc/sssd/sssd.conf
echo "krb5_ccname_template=FILE:%d/krb5cc_%U" >> /etc/sssd/sssd.conf

echo 'Adding SSSD configuration'
echo 'ad_gpo_ignore_unreadable = True' >> /etc/sssd/sssd.conf

echo 'Granting Domain accounts sudo privledges'
echo $domainuser@<domain> ALL=(ALL:ALL) ALL | sudo tee /etc/sudoers.d/<domain user>

systemctl enable --now oddjobd.service

message="
    ###############################
    #   CONFIGURATION COMPLETE    #
    # --------------------------- #
    # RUN THE FOLLOWING TO REBOOT #
    # --------------------------- #
    #     systemctl reboot        #
    ###############################"
echo "$message"
