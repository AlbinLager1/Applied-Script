#!/bin/bash

# ==========================================
# Author: Albin Lager
# Course: Applied Script
# Exercise: 0/1 - Linux
# Version: 2.4
# ==========================================

# Variables
author="Albin Lager"
version="2.4"
current_date=$(date "+%Y-%m-%d %H:%M:%S")
error_count=0

# Print section headers
print_header() {
    echo ""
    echo "=========================================="
    echo "  $1"
    echo "=========================================="
    echo ""
}

# Error handling
report_error() {
    echo "[ERROR] $1" >&2
    ((error_count += 1))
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

    echo "Available processing units:"
    nproc || report_error "Unable to read CPU count"

    echo ""
    echo "System uptime:"
    uptime -p || report_error "Unable to read uptime"

    echo ""
    echo "Memory usage:"
    free -h || report_error "Unable to read memory usage"

    echo ""
    echo "Disk usage for project filesystem:"
    df -h . || report_error "Unable to read disk usage"
}

# Project information
project_info() {
    print_header "PROJECT INFORMATION"

    echo "Script name: $0"

    echo "Absolute path:"
    realpath "$0" || report_error "Unable to resolve path"

    echo ""
    echo "Last modification:"
    stat -c '%y' "$0" || report_error "Unable to read modification time"

    echo ""
    echo "Script size: $(wc -c < "$0") bytes"
    echo "Number of lines: $(wc -l < "$0")"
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
    security_checks

    print_header "END OF REPORT"

    echo "Errors: $error_count"

    if [ "$error_count" -gt 0 ]; then
        return 1
    fi

    return 0
}

# Network connectivity
network_info() {
    print_header "NETWORK CONNECTIVITY"

    echo "Testing local network stack..."

    if ping -c 2 127.0.0.1 > /dev/null; then
        echo "Loopback test: OK"
    else
        report_error "Loopback test failed"
    fi

    echo ""
    echo "Testing GitHub repository connection..."

    if git ls-remote --exit-code origin HEAD > /dev/null; then
        echo "GitHub connection: OK"
    else
        report_error "GitHub connection failed"
    fi
}

# Security configuration checks
# Adapted from LinPEAS release 20261230-074ae668
# https://github.com/peass-ng/PEASS-ng

security_checks() {
    print_header "SECURITY CONFIGURATION"

    # LinPEAS line 8762 - ASLR configuration
    echo "Checking ASLR..."

    local aslr

    if aslr=$(cat /proc/sys/kernel/randomize_va_space 2>/dev/null); then
        case "$aslr" in
            0)
                echo "[WARNING] ASLR is disabled"
                ;;
            1)
                echo "[WARNING] ASLR is partially enabled"
                ;;
            2)
                echo "[OK] Full ASLR is enabled"
                ;;
            *)
                report_error "Unexpected ASLR configuration"
                ;;
        esac
    else
        report_error "Unable to read ASLR configuration"
    fi

    echo ""

    # LinPEAS line 24586 - passwd write permissions
    echo "Checking /etc/passwd permissions..."

    if [ "$EUID" -eq 0 ]; then
        echo "[WARNING] Run as a non-root user for this check"
    elif [ ! -f /etc/passwd ]; then
        report_error "/etc/passwd is missing"
    elif [ -w /etc/passwd ]; then
        echo "[WARNING] /etc/passwd is writable by the current user"
    else
        echo "[OK] /etc/passwd is not writable by the current user"
    fi
}

# Execute script
main