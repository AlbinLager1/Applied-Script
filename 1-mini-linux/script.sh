#!/bin/bash

# ==========================================
# Author: Albin Lager
# Course: Applied Script
# Exercise: 0 - Linux
# Version: 2.0
# ==========================================

# Variables
author="Albin Lager"
version="2.0"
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
    project_info

    print_header "END OF REPORT"
}

# Execute script
main