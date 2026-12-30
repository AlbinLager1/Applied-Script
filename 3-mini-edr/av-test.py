#importrted libraries
import platform
import sys
import hashlib 
import time
from pathlib import Path

# OS Detect
system = platform.system()

# OS Check
if system == "Windows":
    print("[+] Windows detected. Continuing...")
else:
     print(f"[-] {system} detected. This script requires Windows.")
     sys.exit(1)

#EICAR antivirus test string
eicar_str = r"X5O!P%@AP[4\PZX54(P^)7CC)7}$EICAR-STANDARD-ANTIVIRUS-TEST-FILE!$H+H*"

#Calculate SHA-256 hash
sha256_hash = hashlib.sha256(eicar_str.encode("utf-8")).hexdigest()

print(f"[+] EICAR SHA-256: {sha256_hash}")

# Generate VirusTotal lookup URL
print(f"[+] VirusTotal: https://www.virustotal.com/gui/file/{sha256_hash}")

# Define test file path
file_path = Path.home() / "AV-TEST-NOT-DANGEROUS.txt"

# Write test data
try:
    with open(file_path, "w", encoding="utf-8") as file:
        file.write(eicar_str)

    print(f"[+] File created: {file_path}")

except PermissionError:
    print("[-] Permission denied while creating file.")
    sys.exit(1)

except OSError as error:
    print(f"[-] Failed to create file: {error}")
    sys.exit(1)

time.sleep(3)

try:
    with open(file_path, "r", encoding="utf-8") as file:
        content = file.read()

        # Verify file content
    if content == eicar_str:
        print("[+] File content is unchanged.")
    else:
        print("[!] File content has been modified.")

except FileNotFoundError:
    print("[-] File not found.")

except PermissionError:
    print("[-] Access denied.")

except OSError as error:
    print(f"[-] File operation failed: {error}")

