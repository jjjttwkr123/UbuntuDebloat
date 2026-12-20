#!/bin/bash
set -e
cp ./APT-preferences/snapd-prevention.pref /etc/apt/preferences.d/
apt purge snapd -y
