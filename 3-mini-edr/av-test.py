#importrted libraries
import platform
import sys
import hashlib 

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