# Exercise 02 - MD5 Hashing and Password Security

**Author:** Albin Lager  
**Original code:** Frans Schartau  
**Languages:** Python and Bash  
**Environment:** Kali Linux (VirtualBox)

## Overview

This exercise explores password generation, cryptographic
hash functions and the limitations of precomputed hash databases.

The exercise also introduces collaborative workflows using
GitHub forks and pull requests.

## Test Data Policy

| Property | Value |
|----------|-------|
| Number of test passwords | 10 |
| Password length | 10 characters |
| Character set | Numeric (0-9) |
| Hash algorithm | MD5 |
| Randomness source | Python secrets |
| Salt | None |

## Experiment Results

During my tests, CrackStation successfully identified the tested
numeric passwords containing up to nine digits.

The tested ten-digit passwords were not found in the database.

These results represent my individual observations and do not
establish a universal security threshold.

## Reflection

### How does password length affect database coverage?

Each additional numeric digit increases the number of possible
combinations by a factor of ten.

As the number of combinations increases, the computational
and storage requirements of precomputed databases also increase.

### Why use secrets instead of random?

Python's random module is designed for general-purpose
pseudorandom number generation.

The secrets module provides cryptographically secure randomness
using the operating system's random number generator.

### Why is MD5 unsuitable for password storage?

MD5 is computationally fast and has known cryptographic weaknesses.

Modern password storage should use dedicated password hashing
algorithms such as Argon2id with unique salts.

## Usage

Generate 10 synthetic MD5 hashes:

    python3 safe-hash.py

Run the password recovery exercise:

    ./crack-hash.sh my_passwords.txt '?d?d?d?d?d?d?d?d?d?d'

## Collaboration

The password challenge was completed using GitHub forks
and pull requests. The lab partner successfully recovered
all 10 synthetic test passwords and submitted verification
evidence through a merged pull request.

## Pwned by Partner

![Pwned](pwned.png)

*All 10 passwords cracked. Make a better one next time!*

## Bonus 1 - SSM Pin2 Challenge

The JavaScript source code was inspected to identify
the cryptographic verification algorithm.

Although the variable names suggested otherwise,
the actual algorithm was SHA1(MD5(PIN)).

| Property | Value |
|---|---|
| PIN length | 6 digits |
| Character set | 0-9 |
| Search space | 1,000,000 combinations |
| First hash function | MD5 |
| Second hash function | SHA-1 |
| Salt | None |

The Python script solve-pin2.py performs offline
hash calculations without hardcoding the solution.

### Verification

- Correct PIN successfully recovered.
- Calculated hash matched the challenge hash.
- PIN manually verified on the SSM website.
- Challenge flag successfully displayed.
- Exit code: 0.

### Security reflection

Repeated hashing does not increase the entropy
of a six-digit PIN. The limited search space and
fast hash functions make exhaustive search feasible.

Source: https://sakerhetssm.se/challenges/pin2

ChatGPT assisted with source code analysis,
implementation and documentation.
Results were independently verified by the author.

## Bonus 2 - Yescrypt Password Audit

A Bash script was developed to demonstrate a controlled
offline password audit using John the Ripper.

### Implementation

- Yescrypt hash extraction.
- Support for unshadow.
- Automatic RockYou decompression.
- Temporary workspace and automatic cleanup.
- Input validation and error handling.
- Audit result reporting.

### Verification

The script was successfully tested against synthetic
Yescrypt credentials in Kali Linux.

- Password hashes loaded: 1
- Password hashes recovered: 1
- Password hashes remaining: 0
- Exit code: 0

![Yescrypt audit](yescrypt-audit.png)

### Performance observations

| Virtual CPU cores | Password candidates per second |
|-------------------|--------------------------------|
| 4 | 203.5 |
| 8 | 89.81 |

Increasing the number of virtual CPU cores did not
improve performance in the initial measurements.

Possible contributing factors include memory bandwidth,
thread contention and virtualization overhead.

These observations are limited to the tested environment
and do not constitute a controlled performance benchmark.

### Security reflection

Yescrypt is designed to increase the computational and
memory costs of offline password guessing.

However, weak passwords can still be recovered using
dictionary attacks, even when modern password hashing
algorithms are used.

All verification credentials were synthetic.
No real password hashes were committed to the repository.

### AI assistance

ChatGPT assisted with implementation, troubleshooting,
test design and documentation.

All commands, script execution, result verification
and Git operations were performed by the author.