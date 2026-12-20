#!/bin/bash
set -e

case "${1:-}" in
    NetworkManager|nm)            FILE=NetworkManager.yaml ;;
    systemd-networkd|networkd|nd) FILE=systemd-networkd.yaml ;;
    *)
        echo "usage: sudo $0 {NetworkManager|systemd-networkd}" >&2
        exit 1
        ;;
esac

[[ $EUID -eq 0 ]] || { echo "run as root" >&2; exit 1; }
[[ -f "netplan/$FILE" ]] || { echo "missing netplan/$FILE" >&2; exit 1; }

rm -f /etc/netplan/*.yaml
cp "netplan/$FILE" /etc/netplan/
chmod 600 "/etc/netplan/$FILE"
netplan generate

