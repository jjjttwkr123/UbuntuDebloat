#!/bin/bash
set -e
echo "Defaults !pwfeedback" > /etc/sudoers.d/00-nopwfeedback
chmod 440 /etc/sudoers.d/00-nopwfeedback
chown root:root /etc/sudoers.d/00-nopwfeedback
