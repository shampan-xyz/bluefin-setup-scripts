#!/bin/bash

if [[ ! -z $SUDO_USER ]]; then
  echo 'Do not run this script with sudo. Please try again.'
  exit 1
fi

echo "Generating SSH keys..."
keyfile=~/.ssh/kubernetes

if [ -f $keyfile ]; then
   echo "Key $keyfile already exists."
else
  ssh-keygen -t ed25519 -C "ssh key for kubernetes" -f "$keyfile" -N ""
fi

cat "$keyfile.pub" | wl-copy
echo ""
echo "*****"
echo "Your public SSH key has been copied to the clipboard."
echo "Add it to the on premise servers"
echo "*****"
echo ""
