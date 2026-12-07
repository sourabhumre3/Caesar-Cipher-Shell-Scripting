
# 🔐 Caesar Cipher Security Tool

A command-line cryptography tool developed using Bash Shell Scripting. This project implements the classical Caesar Cipher algorithm for text encryption, decryption, and brute-force cryptanalysis.

---

## 📌 About The Project

Caesar Cipher is a classical substitution encryption technique in which each alphabet is shifted by a fixed number of positions.

This project demonstrates basic cryptography concepts and Linux shell scripting through an interactive command-line interface.

## ✨ Features

- Text Encryption
- Text Decryption
- Custom Shift Key (1–25)
- Brute Force Attack (25 possible keys)
- Uppercase and Lowercase Support
- Preserves Spaces and Special Characters
- Interactive CLI Menu
- Input Validation

## 🛠️ Technologies Used

- Kali Linux
- Bash Shell Scripting
- Linux Command Line
- Git & GitHub
- Caesar Cipher Algorithm

## 📂 Project Structure

```text
Caesar-Cipher/
│
├── cipher.sh
├── README.md
└── screenshots/
    ├── menu.png
    ├── encryption.png
    ├── decryption.png
    └── brute-force.png
```

## ⚙️ Installation & Setup

### 1. Clone the Repository

```bash
git clone https://github.com/sourabhumre3/Caesar-Cipher-Shell-Scripting.git
```

### 2. Navigate to Project Directory

```bash
cd Caesar-Cipher-Shell-Scripting
```

### 3. Give Execution Permission

```bash
chmod +x cipher.sh
```

### 4. Run the Script

```bash
./cipher.sh
```

If needed, run directly with Bash:

```bash
bash cipher.sh
```

## 🚀 How to Use

After running the script, the following menu appears:

```text
==================================
       CAESAR CIPHER TOOL
==================================
1. Encryption
2. Decryption
3. Brute Force Attack
4. Exit
==================================
```

### 1. Encryption

Enter plaintext and a shift key to generate encrypted text.

Example:

```text
Plaintext: HELLO WORLD
Shift Key: 3
Encrypted: KHOOR ZRUOG
```

### 2. Decryption

Enter ciphertext and the original shift key.

Example:

```text
Ciphertext: KHOOR ZRUOG
Shift Key: 3
Decrypted: HELLO WORLD
```

### 3. Brute Force Attack

The program tries all 25 possible shift keys to help identify the original plaintext.

Example:

```text
Ciphertext: KHOOR

Key 1: JGNNQ
Key 2: IFMMP
Key 3: HELLO
Key 4: GDKKN
```

## 📸 Screenshots

### Main Menu
![Main Menu](screenshots/menu.png)

### Encryption
![Encryption](screenshots/encryption.png)

### Decryption
![Decryption](screenshots/decryption.png)

### Brute Force Attack
![Brute Force](screenshots/brute-force.png)

## 🎯 Learning Objectives

- Understanding classical cryptography
- Implementing encryption and decryption algorithms
- Learning Bash functions and loops
- Working with conditional statements
- Using Linux command-line tools
- Understanding brute-force cryptanalysis
- Managing projects with Git and GitHub

## 🔮 Future Improvements

- File Encryption and Decryption
- Frequency Analysis
- Activity Logging
- Improved Input Validation

## ⚠️ Disclaimer

This project is developed for educational and learning purposes only.

Caesar Cipher is a classical and weak encryption technique. It should not be used to protect sensitive or confidential information.

## 👨‍💻 Author

**Sourabh Umre**

Cyber Security Enthusiast

GitHub: [@sourabhumre3](https://github.com/sourabhumre3)

---

⭐ If you find this project useful, consider giving it a star!
