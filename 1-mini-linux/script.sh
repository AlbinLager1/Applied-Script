#!/bin/bash

# ==========================================
# Author: Albin Lager
# Course: Applied Script
# Exercise: 0 - Linux
# Version: 2.1
# ==========================================

# Variables
author="Albin Lager"
version="2.1"
current_date=$(date "+%Y-%m-%d %H:%M:%S")

# Print section headers
print_header() {
    echo ""
    echo "=========================================="
    echo "  $1"
    echo "=========================================="
    echo ""
}

# Report information
report_info() {
    echo "Author: $author"
    echo "Version: $version"
    echo "Date: $current_date"
}

# Current user
user_info() {
    print_header "CURRENT USER"

    echo "Username: $USER"
    echo "Home directory: $HOME"
    echo "Working directory: $PWD"
    echo "Login shell: $SHELL"
}

# Script environment
system_info() {
    print_header "SCRIPT ENVIRONMENT"

    echo "Bash version: $BASH_VERSION"
    echo "Current date: $(date +%F)"
    echo "Current time: $(date +%T)"
    echo "Timezone: $(date +%Z)"
}

# Resource usage
resource_usage() {
    print_header "RESOURCE USAGE"

    echo "Memory usage:"
    free -h

    echo ""
    echo "Disk usage for project filesystem:"
    df -h .
}

# Project information
project_info() {
    print_header "PROJECT INFORMATION"

    echo "Script name: $0"

    echo ""
    echo "Script size:"
    du -h "$0"

    echo ""
    echo "Number of lines:"
    wc -l < "$0"
}

# Main function
main() {
    print_header "LINUX SYSTEM REPORT"

    report_info
    user_info
    system_info
    resource_usage
    network_info
    project_info

    print_header "END OF REPORT"
}

# Network connectivity
network_info() {
    print_header "NETWORK CONNECTIVITY"

    echo "Testing local network stack..."

    if ping -c 2 127.0.0.1 > /dev/null; then
        echo "Loopback test: OK"
    else
        echo "Loopback test: FAILED" >&2
    fi

    echo ""
    echo "Testing GitHub repository connection..."

    if git ls-remote --exit-code origin HEAD > /dev/null; then
        echo "GitHub connection: OK"
    else
        echo "GitHub connection: FAILED" >&2
    fi
}

# Execute script
main