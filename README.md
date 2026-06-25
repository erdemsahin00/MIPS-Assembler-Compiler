# MIPS Assembler Compiler

## 📌 Project Overview
This repository contains a high-performance software-based instruction assembler developed in **C (C11 Standard)**[cite: 3]. The program acts as a custom compiler that translates a given MIPS assembly program into its exact 32-bit binary and zero-padded hexadecimal machine code representations, strictly relying on stdout[cite: 3].

A core architectural restriction of this project is that it **does not hard-code** any instruction formats, opcodes, or field positions[cite: 3]. Instead, the compiler is fully driven by parsing definition templates dynamically at run-time[cite: 3].

## 🧠 Algorithmic Execution & Pipeline
The assembler processes the input files through a structured data translation workflow via command-line arguments (`registers.txt`, `instructions.txt`, `program.txt`)[cite: 3]:

1. **Register Table Parsing:** Reads register-to-binary mapping data dynamically[cite: 3].
2. **Instruction Template Extraction:** Parses separate syntax strings and spaces-separated 32-bit binary layout definitions (handling `s`, `t`, `d`, and variable-length immediate `i` bit-widths)[cite: 3].
3. **Instruction Decoding Loops:**
   * **R-Type Encoding (`encode_r_type`):** Maps specific source, target, and destination registers according to placeholder positioning[cite: 3].
   * **I-Type Encoding (`encode_i_type`):** Computes raw immediate constraints[cite: 3].
   * **PC-Relative Branch Offset Mapping (`encode_branch`):** Automatically computes relative offsets for control instructions like `beq` using the formula: `(Target - (PC + 4)) / 4`[cite: 3].
   * **J-Type Instruction Indexing (`encode_j_type`):** Directly translates target byte boundaries into standard 26-bit instruction indices[cite: 3].
4. **Custom Binary Core:** Implements native integer-to-binary string and binary-to-hex conversions from scratch without using forbidden utility libraries (such as `%x` or `itoa`)[cite: 3].

## 🛠️ Tech Stack & Directory
* **Language:** C (C11, compiled with `-Wall -Wextra -Wpedantic`)[cite: 3]
* **Environment:** GCC, Linux/Unix Command Line Tools, Makefiles[cite: 3]
* **Source Architecture:**
  * `main.c` - System I/O and primary execution coordinator.
  * `assembler.c` & `assembler.h` - Dynamic parsing, layout verification, and core encoding functions[cite: 3, 4].
  * `binary.c` & `binary.h` - Custom high-performance two's complement and hexadecimal transformations[cite: 3, 4].

---
*Disclaimer: This repository is part of the BBM234 Computer Organization course assignment at Hacettepe University Computer Engineering Department[cite: 3]. This code complies fully with dynamic execution guidelines and is intended solely for professional and academic demonstration[cite: 3].*
