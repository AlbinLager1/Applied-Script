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

## Collaboration

This section will be updated after the peer review and
GitHub pull request have been completed.

##Pwned by Partner
![Pwned](pwned.png)
*All 10 passwords cracked. Make a better one next time!*
