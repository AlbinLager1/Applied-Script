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
