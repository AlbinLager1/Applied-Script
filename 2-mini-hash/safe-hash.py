#!/usr/bin/env python3
# -*- -*- -*-
"""
Author:         Albin Lager
Original code:  Frans Schartau
Course:         Applied Script
Exercise:       2 - MD5 Hash Generator
Version:        1.0

Description:
    Generates random numeric test data and calculates MD5 hashes.

Warning:
    MD5 is used for educational purposes only.
    It is unsuitable for real-world password storage.
"""

import secrets 
import hashlib

# Fasta konstanter för programmet (Går att ändra på efter behov)
PWD_LGT = 10
NO_PASS = 10

def generate_random_number_string():
    """
    Generates a random string consisting only of digits.
    The length is fixed to PWD_LGT constant.
    
    Returns:
        str: A random string containing only digits (0-9) with fixed length.
        
    Example:
        '4738291650'  # Random 10-digit string
    """
    # Använder secrets.choice för att välja siffror (hyfasd randomisering)
    # Skapar en någorlunda enhetlig fördelning över alla möjliga 10-siffriga kombinationer
    return ''.join(secrets.choice("0123456789") for X in range(PWD_LGT))

def md5_hash(text):
    """
    Calculates the MD5 hash of a given string.
    
    Args:
        text (str): The input string to hash.
        
    Returns:
        str: The hexadecimal representation of the MD5 hash.
        
    Security Note:
        MD5 is cryptographically broken and vulnerable to collision attacks.
        It should not be used for password storage or security-sensitive applications.
        Consider using Argon2id, scrypt or bcrypt with unique salts
        for real-world password storage.
    """
    # encode() konverterar sträng till bytes, vilket krävs av hashlib
    # hexdigest() returnerar hash-värdet som en hexadecimal sträng
    return hashlib.md5(text.encode()).hexdigest()

def main():    
    # Generera och visa lösenorden med deras hash-värden
    for i in range(NO_PASS):
        # Generera ett slumpmässigt lösenord med fast längd
        password = generate_random_number_string()
        
        # Beräkna MD5-hashen för lösenordet
        hash_value = md5_hash(password)
        
        # Formatera och visa resultatet med sekventiell numrering
        print(f"{hash_value}")
    

# Standard Python idiom för att kontrollera om skriptet körs direkt!
if __name__ == "__main__":
    main()
