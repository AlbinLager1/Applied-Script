# Author: Albin Lager
# Course: Applied Script
# Exercise 03 - Windows Defender Telemetry

# Retrieve the four latest Defender events
$events = Get-WinEvent -FilterHashtable @{
    LogName = 'Microsoft-Windows-Windows Defender/Operational'
    Id = 1116, 1117
} -MaxEvents 4 -ErrorAction SilentlyContinue

# Display results
Write-Host "=== Windows Defender Telemetry ===" -ForegroundColor Cyan

if ($events) {
    $events | Format-List TimeCreated, Id, Message
}
else {
    Write-Host "No matching events retrieved." -ForegroundColor Yellow
}