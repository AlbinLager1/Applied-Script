# Exercise 01 - Linux System Information

**Author:** Albin Lager  
**Language:** Bash  
**Environment:** Kali Linux

## Overview

The objective of this exercise is to automate system information
collection in a Linux environment using Bash scripting.

## Features

- Automated information collection
- Structured terminal output
- Error handling
- Output redirection
- Script metadata and version information

## Files

| File | Description |
|------|-------------|
| script.sh | Main Bash script |
| README.md | Exercise documentation |

### Requirements

- Linux
- Bash
- GNU Coreutils
- Git
- ping
- free

The GitHub connectivity test requires access to the
configured remote repository.   

## Usage

Make the script executable:

    chmod +x script.sh

Run the script:

    ./script.sh

### Testing

The script has been tested in two different Linux environments.

| Environment | Distribution | Installation |
|-------------|-------------|--------------|
| Kali Linux | Debian-based | VirtualBox |
| Omarchy | Arch-based | External USB drive |

The script was developed using Visual Studio Code
with Remote SSH and distributed between environments
using a private GitHub repository.

### Example output

![Linux System Report](dump.png)

## Learning Outcomes

- Bash variables and functions
- Linux commands
- Standard input, output and error streams
- File permissions
- Error handling
- Git version control

## Bonus 1 - LinPEAS Security Analysis

Version 2.4 introduces two security configuration checks
adapted from the LinPEAS project.

Source: https://github.com/peass-ng/PEASS-ng

Release: 20261230-074ae668

| Security check | Source line | Purpose |
|---|---|---|
| ASLR configuration | 8762 | Detects disabled or partially enabled ASLR |
| /etc/passwd permissions | 24586 | Detects unexpected write access by an ordinary user |

The checks are read-only and do not modify any system
configuration or require administrator privileges.

Security warnings indicate potential misconfigurations,
not confirmed vulnerabilities.

### Validation

The implemented checks were tested in Kali Linux
as a non-root user on 2026-12-30.

- Full ASLR was enabled.
- /etc/passwd was not writable by the current user.
- No execution errors occurred.
- Exit code: 0.

## Bonus 2 - SSH Commit Signing

Git is configured to sign commits using an Ed25519
SSH key pair.

Ed25519 is a public-key digital signature algorithm
that provides strong security with small keys.

Commit signing helps verify the authenticity and
integrity of commits.

The public key is registered on GitHub as a Signing
Key, while the private key remains on the local system.

### LinPEAS Observations

LinPEAS was executed in the Kali Linux test environment
as the ordinary user kali (UID 1000), without sudo.

| Check | LinPEAS | Custom script | Manual verification |
|---|---|---|---|
| ASLR | Enabled | Full ASLR enabled | Value 2 |
| /etc/passwd | No writable warning | Not writable | Not writable |

The results were consistent across all three verification
methods. No misconfigurations were identified by these
two specific checks.

The original LinPEAS report is stored locally and is not
committed to GitHub because it may contain sensitive
system information.
