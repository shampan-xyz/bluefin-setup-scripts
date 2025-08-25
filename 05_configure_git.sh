#!/bin/bash

if [[ ! -z $SUDO_USER ]]; then
  echo 'Do not run this script with sudo. Please try again.'
  exit 1
fi

echo "Enter your e-mail address, then press enter: "
read email

echo "Enter your full name, then press enter: "
read fullname

echo "Configuring Git user..."
git config --global init.defaultBranch main
git config --global user.email "$email"
git config --global user.name "$fullname"
git config --global alias.co checkout
git config --global alias.br branch
git config --global alias.ci commit
git config --global alias.st status

echo "Generating SSH keys..."
keyfile=~/.ssh/gitlab

mkdir -p ~/.ssh
chmod 700 ~/.ssh

if [ -f $keyfile ]; then
   echo "Key $keyfile already exists."
else
  ssh-keygen -t ed25519 -C "$email" -f "$keyfile" -N ""
fi

cat "$keyfile.pub" | wl-copy
echo ""
echo "*****"
echo "Your public SSH key has been copied to the clipboard."
echo "Add it to GitLab at: https://gitlab.com/profile/keys"
echo "*****"
echo ""
