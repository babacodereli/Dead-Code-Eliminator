# Dead Code Elimination (Compiler Optimization)

This repository contains the implementation of a **Dead Code Elimination** algorithm for an Intermediate Language (IL), developed as the term project for **CSE 351 - Programming Languages**.

The project utilizes **Flex (Lex)** for lexical analysis and **Bison (Yacc)** for syntax analysis, with the core optimization logic implemented in **C++** (using `std::vector` for Live Variable analysis).

## 📄 Project Overview

**Objective:** To analyze a specific Intermediate Language (IL) code and optimize it by removing assignment statements that do not contribute to the final program output.

**Methodology (Reverse-Pass Approach):**
1.  **Reverse Input:** The source code is processed from the last line to the first.
2.  **Liveness Analysis:** A `LiveSet` tracks variables that are needed for future computations.
    * If a variable is in the `LiveSet`, the statement defining it is kept.
    * If not, the statement is considered "Dead Code" and discarded.
3.  **Reverse Output:** The kept statements are reversed back to restore the original order.

## 📂 Repository Structure

The project is organized with documentation in the root and source codes in a subdirectory:

```text
├── Dead-Code-Eliminator/       # Source codes and scripts
│   ├── lexer.l                 # Flex configuration (Token definitions)
│   ├── parser.y                # Bison configuration & C++ Logic (LiveSet management)
│   ├── compile.sh              # Bash script to automate build & execution
│   ├── input.txt               # Sample Intermediate Language code
│   └── final_result.txt        # The optimized output code (generated after run)
├── project report.pdf          # Detailed student report (Implementation details)
├── Project.pdf                 # Original assignment description
└── README.md                   # This documentation file
