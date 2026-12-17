#!/bin/bash

# Author: Albin Lager
# Course: Applied Script
# Exercise: 0 - Linux
# Version: 1.1

# Variables
author="Albin Lager"
version="1.1"
current_date=$(date "+%Y-%m-%d %H:%M:%S")

# Functions
print_header() {
    echo ""
    echo "========================================"
    echo "  $1"
    echo "========================================"
    echo ""
}

# Main
print_header "Applied Script"

echo "Author: $author"
echo "Version: $version"
echo "Date: $current_date"

print_header "Exercise 0"

echo "Script executed successfully!"
