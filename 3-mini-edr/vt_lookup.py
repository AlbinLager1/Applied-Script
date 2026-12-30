# Author: Albin Lager
# Course: Applied Script
# Exercise 03 - VirusTotal Hash Lookup

import argparse
import os
import re
import sys
import requests


def main():
    # Parse command-line arguments
    parser = argparse.ArgumentParser(
        description="Look up a SHA-256 hash using VirusTotal."
    )

    parser.add_argument(
        "sha256",
        help="SHA-256 hash to investigate"
    )

    args = parser.parse_args()
    file_hash = args.sha256.strip().lower()

    # Validate SHA-256 format
    if not re.fullmatch(r"[a-f0-9]{64}", file_hash):
        print("[-] Invalid SHA-256 hash.", file=sys.stderr)
        return 2

    # Retrieve API key from environment
    api_key = os.getenv("VT_API_KEY")

    if not api_key:
        print("[-] Missing VT_API_KEY.", file=sys.stderr)
        return 1

    # Configure API request
    url = f"https://www.virustotal.com/api/v3/files/{file_hash}"

    headers = {
        "x-apikey": api_key
    }

    try:
        # Send HTTP GET request
        response = requests.get(
            url,
            headers=headers,
            timeout=15,
            allow_redirects=False
        )

        # Handle API response
        if response.status_code == 200:
            data = response.json()
            stats = data["data"]["attributes"]["last_analysis_stats"]

            print("\n=== VirusTotal Analysis Report ===")
            print(f"SHA-256: {file_hash}")
            print(f"Malicious:  {stats['malicious']}")
            print(f"Suspicious: {stats['suspicious']}")
            print(f"Harmless:   {stats['harmless']}")
            print(f"Undetected: {stats['undetected']}")

            print("\nFull report:")
            print(f"https://www.virustotal.com/gui/file/{file_hash}")

            return 0

        elif response.status_code == 404:
            print("[-] Hash not found in VirusTotal.")

        elif response.status_code == 401:
            print("[-] Invalid API key.")

        elif response.status_code == 403:
            print("[-] Access denied.")

        elif response.status_code == 429:
            print("[-] API rate limit exceeded. Try again later.")

        else:
            print(f"[-] HTTP error: {response.status_code}")

    except requests.exceptions.Timeout:
        print("[-] Request timed out.")

    except requests.exceptions.RequestException:
        print("[-] Network request failed.")

    except (KeyError, ValueError, TypeError):
        print("[-] Unexpected API response.")

    return 1


if __name__ == "__main__":
    sys.exit(main())