# Dead Code Elimination

A lexer and parser implementation using Flex and Bison to perform backward liveness analysis on a simple programming language.

## Overview

This project implements a compiler that analyzes variable liveness in a simple assignment-based language. It uses **backward liveness analysis** to determine which variables are "live" (their values will be used in the future) at each point in the program.

## Features

- **Lexical Analysis**: Tokenizes input using Flex
- **Syntax Analysis**: Parses input using Bison
- **Liveness Analysis**: Performs backward liveness analysis on variable assignments
- **Reverse Execution**: Processes input in reverse order to implement backward analysis

## Language Syntax

The input language supports:

### Variable Assignments
```
variable = expression
```

### Expressions
- **Binary operations**: `+`, `-`, `*`, `/`, `^`
- **Variables**: Single or multi-character identifiers (`a`, `var`, `x1`)
- **Numbers**: Integer constants (`5`, `42`, `-10`)

### Liveness Declaration
```
{var1, var2, ...}
```
Declares which variables are live at the end of the program.

### Example Input
```
a=2+2
b=2^9
c=d^3
e=5
f=3*4
g=6/2
h=m
p=0
j=j+p
r=e*p
s=a
{r,s}
```

## How It Works

### Backward Liveness Analysis Algorithm

1. **Start from the end**: The last line `{r,s}` declares which variables are live at program termination
2. **Process statements backward**: For each assignment `x = expr`:
   - If `x` is live, output the statement
   - Remove `x` from the live set
   - Add all variables used in `expr` to the live set
3. **Dead code elimination**: Statements assigning to variables that are never used (not live) are omitted from output

### Implementation Details

- **`canliDegiskenler`**: Vector storing currently live variables
- **`sagTarafDegiskenleri`**: Vector storing variables used in the right-hand side of assignments
- **`degiskenCanliMi()`**: Checks if a variable is live
- **`satirIsle()`**: Processes each assignment statement and updates liveness

## File Structure

```
.
├── lexer.l           # Flex lexer specification
├── parser.y          # Bison parser specification
├── compile.sh        # Build and run script
├── input.txt         # Sample input file
├── final_result.txt  # Output with live statements only
└── README.md         # This file
```

## Building and Running

### Prerequisites

- GCC/G++ compiler
- Flex (lexical analyzer generator)
- Bison (parser generator)
- Bash shell

### Compilation

Make the compile script executable:
```bash
chmod +x compile.sh
```

Run the script:
```bash
./compile.sh
```

Or with a custom input file:
```bash
./compile.sh myinput.txt
```

### Manual Compilation

```bash
# Generate parser
bison -d parser.y

# Generate lexer
flex lexer.l

# Rename C files to C++
mv parser.tab.c parser.tab.cpp
mv lex.yy.c lex.yy.cpp

# Compile
g++ parser.tab.cpp lex.yy.cpp -o proje -std=c++11

# Reverse input, run, and reverse output
tail -r input.txt > temp_reversed.txt
./proje < temp_reversed.txt > temp_output.txt
tail -r temp_output.txt > final_result.txt
```

## Example Execution

### Input (`input.txt`)
```
a=2+2
b=2^9
c=d^3
e=5
f=3*4
g=6/2
h=m
p=0
j=j+p
r=e*p
s=a
{r,s}
```

### Output (`final_result.txt`)
```
a=2+2;
e=5;
p=0;
r=e*p;
s=a;
{r, s}
```

### Explanation

- `{r,s}`: Variables `r` and `s` are live at the end
- `s=a`: Kept because `s` is live; makes `a` live
- `r=e*p`: Kept because `r` is live; makes `e` and `p` live
- `p=0`: Kept because `p` is live
- `e=5`: Kept because `e` is live
- `a=2+2`: Kept because `a` is live
- `b`, `c`, `f`, `g`, `h`, `j`: Eliminated (dead code - values never used)

## Token Types

| Token | Description | Example |
|-------|-------------|---------|
| `T_ID` | Identifier | `a`, `var`, `x1` |
| `T_SAYI` | Number | `5`, `-10` |
| `T_ISLEM` | Operator | `+`, `-`, `*`, `/`, `^` |
| `T_ESIT` | Assignment | `=` |
| `T_SOL_PAR` | Left brace | `{` |
| `T_SAG_PAR` | Right brace | `}` |
| `T_VIRGUL` | Comma | `,` |
| `T_NOK_VIRGUL` | Semicolon | `;` |
| `T_YENI_SATIR` | Newline | `\n` |

## Grammar Rules

```
program → baslangic_listesi komutlar

baslangic_listesi → { degiskenler }

degiskenler → T_ID
            | degiskenler , T_ID

komutlar → komut
         | komutlar komut

komut → T_ID = ifade [;] \n
      | \n

ifade → bilesen T_ISLEM bilesen
      | bilesen

bilesen → T_ID
        | T_SAYI
```

## Limitations

- Only supports simple binary expressions (no parentheses for precedence)
- No function calls or control structures
- Limited to integer arithmetic
- Requires exact syntax (spaces may affect parsing)

## Educational Purpose

This project demonstrates:
- **Compiler construction** using Flex and Bison
- **Dataflow analysis** techniques
- **Liveness analysis** for optimization
- **Dead code elimination** principles

## License

This is an educational project. Feel free to use and modify for learning purposes.

## Author

Created as a compiler construction project demonstrating liveness analysis implementation.
