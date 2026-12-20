#!/bin/bash
set -e
cp ./APT-preferences/mozillateam-PPA-priority.pref /etc/apt/preferences.d/
apt-add-repository ppa:mozillateam/ppa
