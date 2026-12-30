#!/bin/bash

# Author: Albin Lager
# Course: Applied Script
# Exercise: 02 - Bonus 2
# Version: 1.0
# Purpose: Offline yescrypt password auditing in a lab environment

set -euo pipefail

if [ "$#" -lt 1 ] || [ "$#" -gt 2 ]; then
    echo "Usage: $0 SHADOW_FILE [PASSWD_FILE]" >&2
    exit 2
fi

shadow_file="$1"
passwd_file="${2:-}"

for tool in john unshadow awk gzip mktemp; do
    if ! command -v "$tool" > /dev/null; then
        echo "[ERROR] Missing dependency: $tool" >&2
        exit 1
    fi
done

if [ ! -f "$shadow_file" ] || [ ! -r "$shadow_file" ]; then
    echo "[ERROR] Shadow file is missing or unreadable" >&2
    exit 1
fi

if [ -n "$passwd_file" ] && [ ! -r "$passwd_file" ]; then
    echo "[ERROR] Passwd file is unreadable" >&2
    exit 1
fi

umask 077

workdir=$(mktemp -d)
trap 'rm -rf -- "$workdir"' EXIT

echo "=== YESCRYPT PASSWORD AUDIT ==="

# Combine passwd and shadow records if supplied.
if [ -n "$passwd_file" ]; then
    unshadow "$passwd_file" "$shadow_file" > "$workdir/merged.txt"
    input_file="$workdir/merged.txt"
else
    input_file="$shadow_file"
fi

# Extract usernames and yescrypt hashes.
if ! awk -F: '
    NF >= 2 && $1 != "" && $2 ~ /^\$y\$/ {
        print $1 ":" $2
        found = 1
    }
    END {
        if (!found) exit 1
    }
' "$input_file" > "$workdir/hashes.txt"; then
    echo "[ERROR] No yescrypt hashes found" >&2
    exit 1
fi

echo "[OK] Yescrypt hashes extracted"

# Locate or decompress the RockYou wordlist.
if [ -r /usr/share/wordlists/rockyou.txt ]; then
    wordlist="/usr/share/wordlists/rockyou.txt"
elif [ -r /usr/share/wordlists/rockyou.txt.gz ]; then
    echo "[*] Decompressing RockYou temporarily..."
    gzip -dc /usr/share/wordlists/rockyou.txt.gz > "$workdir/rockyou.txt"
    wordlist="$workdir/rockyou.txt"
else
    echo "[ERROR] RockYou wordlist not found" >&2
    exit 1
fi

echo "[*] Starting dictionary audit..."

john --format=crypt \
    --wordlist="$wordlist" \
    --pot="$workdir/john.pot" \
    "$workdir/hashes.txt"

echo "=== AUDIT RESULTS ==="

john --show \
    --format=crypt \
    --pot="$workdir/john.pot" \
    "$workdir/hashes.txt"

echo "[+] Audit complete"