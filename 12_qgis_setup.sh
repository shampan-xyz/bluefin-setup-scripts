#!/bin/bash
if [[ ! -z $SUDO_USER ]]; then
  echo 'Do not run this script with sudo. Please try again.'
  exit 1
fi

echo 'Creating Ubuntu distrobox...'
distrobox-create ubuntu-noble -i docker.io/library/ubuntu:24.04 &&
echo 'Entering Box...'
distrobox-enter ubuntu-noble -- bash -c '
set -e

echo "Install dependancies..."
sudo apt update
sudo apt install -y gnupg software-properties-common
sudo wget -O /etc/apt/keyrings/qgis-archive-keyring.gpg https://download.qgis.org/downloads/qgis-archive-keyring.gpg

CODENAME=$(lsb_release -cs)
OUTFILE="/etc/apt/sources.list.d/qgis.sources"

echo "Creating source file..."
sudo tee "$OUTFILE" > /dev/null <<EOF
Types: deb deb-src
URIs: https://qgis.org/ubuntu
Suites: $CODENAME
Architectures: amd64
Components: main
Signed-By: /etc/apt/keyrings/qgis-archive-keyring.gpg
EOF

echo "Update Sources and Install QGIS/Dependancies..."
sudo apt update
sudo apt install -y qgis
sudo apt install -y libqt5sql5-odbc tdsodbc freetds-dev python3-pandas python3-geopandas

qgis &

echo "Updating box..."
sudo apt upgrade -y

echo "Exporting QGIS..."
distrobox-export --app qgis
'

echo 'Changing directory to OSGeow4w tools...'
cd /mnt/CUUATS/Software/osgeo4w/tools

distrobox-enter ubuntu-noble -- bash -c '
set -e
echo "Applying CCRPC Settings..."
python3 -m ccrpc-qgis-setup qgis-config.json
'
