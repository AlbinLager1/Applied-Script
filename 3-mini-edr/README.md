# Exercise 03 – Antivirus Testing and Security Automation

**Author:** Albin Lager  
**Course:** Applied Script (AS20)  
**Institution:** Frans Schartaus Handelsinstitut  
**Languages:** Python, PowerShell and YAML  
**Environment:** Windows 11 and GitHub Actions

## 1. Overview

This exercise investigates how Microsoft Defender responds to
a standardized antivirus test signature.

The exercise combines endpoint security, cryptographic hashing,
security telemetry, threat intelligence and automated security
testing through a CI pipeline.

The EICAR test signature was used to simulate malware detection
without introducing actual malicious software.

## 2. Learning Objectives

- Implement operating system verification.
- Calculate SHA-256 hashes using Python.
- Understand Indicators of Compromise (IOCs).
- Investigate antivirus detection and quarantine.
- Retrieve Windows Defender security events.
- Integrate the VirusTotal API.
- Implement automated security scanning using GitHub Actions.
- Enforce security checks through branch protection.

## 3. Project Structure

| File | Description |
|------|-------------|
| av-test.py | Antivirus testing and SHA-256 calculation |
| get-telemetry.ps1 | Windows Defender event log analysis |
| vt_lookup.py | VirusTotal API integration |
| requirements.txt | Python dependencies |
| dump.png | Script execution evidence |
| screenshots/ | Additional verification evidence |
| ../.github/workflows/malware-scan.yml | ClamAV security workflow |

## 4. Requirements

- Windows 11
- Python 3
- PowerShell
- Microsoft Defender Antivirus
- Enabled real-time protection
- VirusTotal API key for the optional lookup
- Git and GitHub

### Installation

Run the following commands from the repository root.

```powershell
cd 3-mini-edr
python -m pip install -r requirements.txt
```

## 5. Antivirus Testing

### Implementation

The Python script uses the following modules.

| Module | Purpose |
|--------|---------|
| platform | Operating system detection |
| sys | Exit codes |
| hashlib | SHA-256 calculation |
| pathlib | File path management |
| time | Execution delay |

The script verifies that it is running on Windows before
continuing with operating system-specific operations.

It calculates the SHA-256 hash of the EICAR test signature
and generates a VirusTotal lookup URL.

The script then attempts to create a test file and checks
its availability after a three-second delay.

Exception handling is used to manage file access errors
and missing files.

### Execution

```powershell
python av-test.py
```

### SHA-256

```text
275a021bbfb6489e54d471899f7db9d1663fc695ec2fe2a2c4538aabf651fd0f
```

[View VirusTotal report](https://www.virustotal.com/gui/file/275a021bbfb6489e54d471899f7db9d1663fc695ec2fe2a2c4538aabf651fd0f)

### Execution Evidence

![Script execution](dump.png)

## 6. Windows Defender Telemetry

The PowerShell script retrieves security events from the
Microsoft Windows Defender Operational event log.

The following event IDs were investigated.

| Event ID | Description |
|----------|-------------|
| 1116 | Threat detected |
| 1117 | Remediation action performed |

### Execution

```powershell
.\get-telemetry.ps1
```

### Additional Verification

```powershell
Get-MpThreatDetection |
    Select-Object -First 2 InitialDetectionTime, ThreatID, Resources, ActionSuccess
```

### Detection Results

| Property | Result |
|----------|--------|
| Threat name | Virus:DOS/EICAR_Test_File |
| Threat ID | 2147519003 |
| Severity | Severe |
| Detection source | Real-time protection |
| Process | python.exe |
| Test filename | AV-TEST-NOT-DANGEROUS.txt |
| Remediation action | Quarantine |
| Error code | 0x00000000 |
| Remediation status | Successful |

### Detection Timeline

Two separate tests were conducted on December 30, 2026.

| Event | Test 1 | Test 2 |
|-------|--------|--------|
| Detection (1116) | 21:05:21 | 21:09:00 |
| Quarantine (1117) | 21:05:37 | 21:09:15 |
| Recorded interval | 16 seconds | 15 seconds |

Average recorded interval: **15.5 seconds**

![Defender detection and quarantine](screenshots/detection-quarantine.png)

### Analysis

Microsoft Defender successfully identified and quarantined
the EICAR test file during both tests.

The recorded interval between detection and remediation
was longer than the three-second delay implemented in the
Python script.

This demonstrates the importance of combining file system
observations with security telemetry.

A missing file alone cannot establish whether an antivirus
solution has quarantined, deleted or blocked the file.

The Defender event logs provided additional evidence of the
actual remediation action.

The measured intervals represent differences between event
timestamps and should not be interpreted as precise detection
latency.

## 7. Bonus 1 – VirusTotal API Integration

### Purpose

The purpose of this bonus exercise was to automate threat
intelligence lookups using the VirusTotal API.

The script accepts a SHA-256 hash as a command-line argument,
validates its format and retrieves the corresponding analysis
report through an HTTP GET request.

Only the hash is submitted to VirusTotal.

### Technologies

| Module | Purpose |
|--------|---------|
| argparse | Command-line arguments |
| os | Environment variables |
| re | Input validation |
| requests | HTTP communication |
| sys | Exit code management |

### API Key Management

The API key is retrieved from the VT_API_KEY environment
variable to avoid hardcoding credentials in the source code.

Configure the environment variable in PowerShell.

```powershell
$secret = Read-Host "VirusTotal API key" -AsSecureString
$env:VT_API_KEY = [System.Net.NetworkCredential]::new("", $secret).Password.Trim()
$secret.Dispose()
```

The API key should never be committed to version control.

### Usage

Display the help menu.

```powershell
python vt_lookup.py --help
```

Perform a SHA-256 lookup.

```powershell
python vt_lookup.py 275a021bbfb6489e54d471899f7db9d1663fc695ec2fe2a2c4538aabf651fd0f
```

Test invalid input.

```powershell
python vt_lookup.py abc123
```

### HTTP Error Handling

| HTTP Status | Description |
|-------------|-------------|
| 200 | Successful request |
| 401 | Invalid or missing authentication |
| 403 | Access denied |
| 404 | Hash not found |
| 429 | API rate limit exceeded |

Network exceptions and request timeouts are also handled.

### Exit Codes

| Code | Description |
|------|-------------|
| 0 | Successful lookup |
| 1 | API, configuration or network error |
| 2 | Invalid input |

### VirusTotal Results

The following results were retrieved during testing.

| Classification | Engines |
|----------------|---------|
| Malicious | 66 |
| Suspicious | 0 |
| Harmless | 0 |
| Undetected | 2 |

![VirusTotal API results](screenshots/virustotal-api.png)

### Analysis

Of the 68 results in the displayed categories, 66 classified
the EICAR test signature as malicious, representing 97.06%.

Although EICAR is harmless, antivirus products intentionally
recognize its signature to support security testing.

An undetected classification does not automatically establish
that a file is safe.

VirusTotal results may change over time as antivirus engines
and detection databases are updated.

### Troubleshooting

During development, an HTTP 400 response was encountered.

The API key environment variable was recreated and its length
was verified without exposing the credential.

The following request completed successfully.

This reinforced the importance of validating configuration
and protecting sensitive information during troubleshooting.

## 8. Bonus 2 – Automated Security Scanning

### Purpose

A Continuous Integration pipeline was implemented using
GitHub Actions and ClamAV to automatically scan repository
files for known malware signatures.

The workflow introduces automated security verification
into the development process.

### Workflow Location

[malware-scan.yml](../.github/workflows/malware-scan.yml)

### Workflow Configuration

| Property | Configuration |
|----------|---------------|
| Platform | GitHub Actions |
| Runner | ubuntu-latest |
| Antivirus | ClamAV |
| Triggers | Push and pull request |
| Target branch | main |
| Repository permissions | Read-only contents |
| Timeout | 15 minutes |

### Workflow Process

```mermaid
flowchart TD
    A[Push or Pull Request] --> B[Checkout repository]
    B --> C[Install ClamAV]
    C --> D[Update signatures]
    D --> E[Scan repository]
    E --> F{Scan result}
    F -->|Clean| G[Security check passed]
    F -->|Detection| H[Security check failed]
    F -->|Scanner error| H
    H --> I[Merge blocked on PR]
```

### ClamAV Exit Codes

| Exit Code | Description |
|-----------|-------------|
| 0 | No malware detected |
| 1 | Malware detected |
| 2 | Scanner error |

### Initial Workflow Execution

The initial workflow completed successfully in 57 seconds.

![Successful pipeline](screenshots/pipeline-success.png)

## 9. Branch Protection

A GitHub branch ruleset named Main Branch Protection was
implemented to protect the main branch.

The configuration requires pull requests and a successful
ClamAV security check before merging.

![Branch protection](screenshots/branch-protection.png)

## 10. CI Security Validation

A separate test branch was created.

```text
test/clamav-detection
```

The purpose was to verify that the security workflow could
identify the EICAR test file and prevent merging when the
required security check failed.

### Test 1 – Failed Security Check

The EICAR test file was introduced on the test branch.

The workflow failed after 31 seconds.

![ClamAV scan results](screenshots/clamav-detection.png)

### Test 2 – Merge Protection

GitHub marked the security check as required and prevented
the pull request from being merged.

![Blocked merge](screenshots/merge-blocked.png)

### Test 3 – Pipeline Recovery

The test file was removed in a subsequent commit.

The workflow completed successfully in 27 seconds and the
merge button became available again.

![Pipeline recovery](screenshots/pipeline-recovery.png)

### Validation Summary

| Test | Expected Result | Actual Result |
|------|-----------------|---------------|
| Initial scan | Pass | Pass |
| EICAR test file present | Fail | Fail |
| Merge after failed check | Blocked | Blocked |
| Test file removed | Pass | Pass |
| Merge after successful check | Available | Available |

### Security Analysis

The testing demonstrated that automated security checks
can enforce security requirements during development.

Combining malware scanning with branch protection reduces
the risk of introducing known malicious files into the main
branch through pull requests.

This is an example of a shift-left security approach,
where security controls are introduced earlier in the
software development lifecycle.

## 11. Limitations and Future Improvements

The EICAR test verifies detection of a standardized signature.
It does not establish protection against all malware,
zero-day threats or advanced attack techniques.

Potential improvements include:

- Configurable file verification delays.
- Structured JSON logging.
- Automated unit tests.
- Secret scanning.
- Static application security testing.
- Dependency vulnerability scanning.
- Automated correlation of Defender events.

## 12. AI-Assisted Development

ChatGPT was used during development to assist with:

- Python and PowerShell implementation.
- Exception handling and input validation.
- VirusTotal API integration.
- Git troubleshooting.
- GitHub Actions configuration.
- Documentation and technical explanations.

The generated suggestions were integrated and tested
manually by the author.

Verification included local script execution, inspection
of Windows Defender telemetry, VirusTotal API requests
and GitHub Actions workflow validation.

## 13. Conclusion

This exercise demonstrated how Python, PowerShell and
GitHub Actions can be combined to automate security testing
and investigate endpoint protection.

Microsoft Defender successfully detected and quarantined
the standardized test file.

VirusTotal provided additional threat intelligence, while
the GitHub Actions pipeline demonstrated automated security
verification and enforcement through branch protection.

## 14. References

- [EICAR](https://www.eicar.org/)
- [VirusTotal API](https://docs.virustotal.com/)
- [Microsoft Defender](https://learn.microsoft.com/en-us/defender-endpoint/)
- [ClamAV](https://docs.clamav.net/)
- [GitHub Actions](https://docs.github.com/en/actions)
- [Python hashlib](https://docs.python.org/3/library/hashlib.html)