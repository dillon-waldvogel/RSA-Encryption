# A Comparison of Encryption Methods Using Prime and Non-Prime Techniques in MATLAB

## Overview

This project demonstrates and compares different encryption and decryption methods using MATLAB. The goal is to help users understand how simple encryption methods differ from more advanced prime-based techniques.

The program allows a user to enter a message, encrypt it using multiple methods, decrypt it back to the original message, and compare the results.

## Project Goals

- Understand different types of encryption techniques
- Compare prime-based and non-prime-based encryption methods
- Implement multiple encryption algorithms in MATLAB
- Allow users to experiment with encryption methods
- Explain encryption concepts in a simple and visual way

## Encryption Methods

### Non-Prime Methods

- Caesar Cipher
- Simple Substitution Cipher

### Prime-Based Methods

- Simplified RSA-style encryption
- Modular arithmetic with prime numbers
- Prime-based rounding functions inspired by `ceil` and `floor`

## Features

- Accepts text input from the user
- Converts text into numeric values when needed
- Encrypts messages using different methods
- Decrypts messages back to the original text
- Displays and compares encrypted outputs
- Helps visualize the differences between encryption techniques

## Technical Approach

The MATLAB program follows these steps:

1. Ask the user to enter a message
2. Convert the message into numeric form if required
3. Apply Caesar Cipher encryption
4. Apply simple substitution encryption
5. Apply prime-based modular encryption
6. Decrypt each encrypted message
7. Display and compare the results

## How to Run

1. Open MATLAB.
2. Download or clone this repository.
3. Open the project folder in MATLAB.
4. Run the main program:

```matlab
rsa_demo.m
