#!/bin/bash
# Enkelt script för MD5-hashcracking med hashcat
# Användning: ./crack-hash.sh [HASH_FILE] [MASK] 

# ==========================================
# Author:        Albin Lager
# Original code: Frans Schartau
# Course:        Applied Script
# Exercise:      2
# Version:       1.0
# ==========================================

# Standardinställningar
HASH_FILE="${1:-mina_hashar.txt}"   # 1: Sökväg till fil med hashes
MASK="${2:-?d?d?d?d?d?d?d?d?d?d}"  		# 2: beskriver att det är siffror lödenordet består av och hur många siffror lösenordet är
HASH_TYPE="0"    				# 0 beskriver att de är MD5 som användes på lödsenorden
ATTACK_MODE="3"  				# 3 beskriver att de ska vara bruttforce attack

# Kontrollera att hashcat är installerat
if ! command -v hashcat &> /dev/null; then
    echo "ERROR: hashcat är inte installerat!"
    echo "Installera med: sudo apt install hashcat"
    exit 1
fi

echo "=== Hashcat Professional MD5 Cracker ==="
hashcat --version | head -n 1
echo "=================="
echo "[*] Startar hashcat ..."
echo "=================="

# Kör hashcat
hashcat -m "$HASH_TYPE" -a "$ATTACK_MODE" "$HASH_FILE" "$MASK" -O -w 3 --force

echo "[!] Knäckta lösenord (--show):"
echo "=================="
hashcat -m "$HASH_TYPE" "$HASH_FILE" --show --force
echo "=================="
echo "[*] Hashcat körning slutförd! Allt OK!"
