#!/bin/bash

if [[ -z $SUDO_USER ]]; then
  echo 'This script must be run with sudo. Please try again.'
  exit 1
fi

# Kerberos
cat <<EOT > /etc/krb5.conf
[libdefaults]
default_realm = <DOMAIN_NAME_ALL_CAPS>
dns_lookup_realm = true
dns_lookup_kdc = true
EOT

# NTP
echo "NTP=<IP>" >> /etc/systemd/timesyncd.conf
timedatectl set-ntp true
systemctl restart systemd-timesyncd.service
timedatectl --adjust-system-clock

# Realmd
cat <<EOT > /etc/realmd.conf
[users]
default-home = /home/%U@%D
default-shell = /bin/bash

[active-directory]
default-client = sssd
os-name = Bluefin Workstation
os-version = <version #>

[service]
automatic-install = no

[<lower_case_domain_name>]
fully-qualified-names = yes
automatic-id-mapping = no
user-principal = yes
manage-system = yes
EOT

# Hosts
cat << 'EOF' | sudo tee -a /etc/hosts
<server-ip 1> <name1>
<server-ip 2> <name2>
<server-ip 3> <name3>
<server-ip 4> <name4>
EOF

# PAM
echo "session optional pam_mkhomedir.so" >> /etc/pam.d/common-session
