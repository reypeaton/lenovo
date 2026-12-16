#!/bin/bash
set -e

sudo apt update

sudo apt install -y \
qgis qgis-plugin-grass \
libreoffice libreoffice-l10n-es \
gimp audacity \
wine winetricks git \
software-properties-common \
r-base r-base-dev \
python3-pip python3-venv \
gdal-bin

wget -O /tmp/google-chrome.deb \
https://dl.google.com/linux/direct/google-chrome-stable_current_amd64.deb

sudo apt install -y /tmp/google-chrome.deb

sudo apt clean
