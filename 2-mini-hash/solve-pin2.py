#!/usr/bin/env python3

"""
Author: Albin Lager
Course: Applied Script
Exercise: 02 - Bonus 1
Version: 1.0

Purpose:
    Solve the SSM Pin2 educational CTF challenge
    using offline hash calculations.
"""

import argparse
import hashlib
import re


def calculate_hash(pin):
    md5_digest = hashlib.md5(pin.encode("ascii")).digest()
    return hashlib.sha1(md5_digest).hexdigest()


def solve_pin(target_hash):
    for number in range(1_000_000):
        pin = f"{number:06d}"

        if calculate_hash(pin) == target_hash:
            return pin

    return None


def main():
    parser = argparse.ArgumentParser(
        description="SSM Pin2 CTF solver"
    )

    parser.add_argument(
        "target_hash",
        help="Target SHA-1 hash from the challenge"
    )

    args = parser.parse_args()
    target_hash = args.target_hash.lower()

    if not re.fullmatch(r"[0-9a-f]{40}", target_hash):
        parser.error("Expected a 40-character hexadecimal hash")

    print("[*] Algorithm: SHA1(MD5(PIN))")
    print("[*] PIN length: 6 digits")
    print("[*] Searching up to 1,000,000 combinations")

    pin = solve_pin(target_hash)

    if pin is None:
        print("[ERROR] No matching PIN found")
        return 1

    print(f"[OK] PIN found: {pin}")
    print(f"[OK] Verified hash: {calculate_hash(pin)}")

    return 0


if __name__ == "__main__":
    raise SystemExit(main())
    