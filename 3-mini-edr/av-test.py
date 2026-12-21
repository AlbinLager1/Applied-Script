import platform
import sys

system = platform.system()

# Verify operating system
if system == "Windows":
    print("[+] Windows detected. Continuing...")
else:
    print("[-] Unsupported operating system.")
    sys.exit(1)

