#!/bin/bash

if [[ ! -z $SUDO_USER ]]; then
  echo 'Do not run this script with sudo. Please try again.'
  exit 1
fi

# Download kubernetes config
git clone <link-to-kubernetes-config-repo> ~/.local/kubernetes/<file-name>

# Download the bashrc configurations
git clone <link-to-bashrc.d-repo> ~/.bashrc.d
