#!/bin/bash
set -e
apt-add-repository ppa:mozillateam/ppa
cp ./APT-preferences/mozillateam-PPA-priority.pref /etc/apt/preferences.d/
