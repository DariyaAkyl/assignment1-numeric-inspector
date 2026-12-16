# Assignment 1: Numeric Data Inspector

## A. Project Overview
This project is a small x86-64 assembly program called "Numeric Data Inspector", written in NASM syntax and built in SASM.

The purpose of the project is to show how numbers of different sizes, like - byte, word, doubleword, quadword, positive and negative numbers, and constants work in assembly. The program loads values from memory into CPU registers, copies them into other memory cells, and runs basic math operations (addition, subtraction, multiplication, division, and adding a positive number to a negative one). Instead of printing text to the console, the results are checked directly by looking at the registers and memory in SASM.

## B. Environment and Program Structure
- Development Environment: SASM IDE configured for x86-64 architecture, NASM assembler, and Intel syntax.

- Program Sections:
    - '.data': stores variables that start with a value (db, dw, dd, dq) and constants (equ).
    - '.bss': stores empty reserved space (resq) for results.
    - '.text': executable CPU instructions - the code that runs.

- Entry Point: It is defined with 'global main' and 'main:' labels, and ends with 'xor rax, rax' and 'ret'.

- Role of Registers and Memory: Registers provide direct operand storage for CPU instructions during execution; Memory holds larger data structures and results across steps.

## C. Data Representation
- Declared data types and sizes:
    - 'db' (define Byte): 1 byte / 8 bits ('byte_value' = '0x2A' = '42')
    - 'dw' (define Word): 2 bytes / 16 bits ('word_value' = '0x1234' = '4660')
    - 'dd' (define Doubleword): 4 bytes / 32 bits ('dword_value' = '0x12345678' = '305419896')
    - 'dq' (define Quadword): 8 bytes / 64 bits ('qword_value' = '0x1122334455667788', 'first_number' = '125', 'second_number' = '8', 'signed_number' = '-37')
    - 'equ': symbolic constant, it is an immediate value rather than stored as a memory variable

- Binary and Hexadecimal representation:
    - Decimal '42' ('byte_value') = binary '0010 1010' = hex '0x2A'
    - Decimal '125' ('first_number') = binary '0111 1101' = hex '0x7D'
    - Decimal '8' ('second_number') = binary '0000 1000' = hex '0x08'
    - 'word_value' ('4660') = '0x1234'; 'dword_value' ('305419896') = '0x12345678; 'qword_value' = '0x1122334455667788'

- Signed and Unsigned, Two's Complement:
    - Unsigned integers use only non-negative values; signed integers represent positive and negative values using two's complement (it inverts the bits and adds 1)
    - '-37' in 64-bit two's complement is '0xFFFFFFFFFFFFFFDB'; adding '8' (-37 + 8 = -29) gives '0xFFFFFFFFFFFFFFE3'

- Little-endian representation of 'qword_value':
    - x86-64 uses little-endian order, which means the least significant byte sits at the lowest memory address, and makes the access easier, slicing it
    - In memory (lowest to highest address), '0x1122334455667788' is stored as bytes - '88 77 66 55 44 33 22 11'

- Registers, Memory, 'MOV' and 'MOVZX', Instruction Pointer:
    - Registers are fast, small storage inside the CPU; memory is larger system storage accessed by addresses
    - 'MOV' transfers data that matches size (32bit writes to 'ECX' zero the upper 32bits of 'RCX')
    - 'MOVZX' zero-extends smaller operands (8bit / 16bit) into a wider destination by filling upper bits with 0
    - 'RIP' (instruction pointer) tracks the address of the next instruction to execute

## D. Implementation and Results
- Data transfer instructions:
    - 'MOV' transfers data that matches size (32bit writes to 'ECX' zero the upper 32bits of 'RCX')
    - 'MOVZX'zero-extends smaller operands (8bit / 16bit) into a wider destination by filling upper bits with 0

- Arithmetic instructions implemented:
    - 'ADD': computes '125+8=133' ('0x85') and stores the result in memory
    - 'SUB': computes '125-8=117' ('0x75') and stores the result in memory
    - 'IMUL': computes '125*8=1000' ('0x3E8') and stores the result in memory
    - 'DIV': shows division of 125 by 8 ('RAX' / 'RDX:RAX'), and produces quotient '15' ('0x0F') and remainder '5' ('0x05') (which are saved to separate variables)
    - Signed addition: adds 'second_number' (8) to 'signed_number' (-37), and produces '-29' in memory.

- Expected vs Actual Results:

| Operation | Expression | Expected (Dec) | Actual (Dec) | Actual (Hex) | Status |
| :--- | :--- | :--- | :--- | :--- | :--- |
| Addition | 125 + 8 | 133 | 133 | 0x85 | Match |
| Subtraction | 125 - 8 | 117 | 117 | 0x75 | Match |
| Multiplication | 125 * 8 | 1000 | 1000 | 0x3E8 | Match |
| Division (quotient) | 125 / 8 | 15 | 15 | 0x0F | Match |
| Division (remainder) | 125 % 8 | 5 | 5 | 0x05 | Match |
| Signed addition | -37 + 8 | -29 | -29 | 0xFFFFFFFFFFFFFFE3 | Match |

- SASM screenshots:
![Registers and memory after Part B](docs/screenshots/partb_registers_and_memory.png)
![Division registers in Part C](docs/screenshots/partc_division_registers.png)
![Arithmetic results in memory in Part C](docs/screenshots/partc_results_memory.png)

## E. Instructions to Assemble and Run 
- Source File: 'numeric_inspector.asm'
- Required environment configuration:
    - SASM IDE
    - Assembler: NASM
    - Architecture: x86-64
    - Syntax: Intel
- Steps to open, assemble and run in SASM:
    1. Open SASM and go to "Settings" -> "Build" to choose "NASM" and set mode "x86-64"
    2. Open 'numeric_inspector.asm' by "File" -> "Open" (or you can create a new file by "File" -> "Save")
    3. Click "Build" -> "Build and Run" in SASM to assemble
    4. Use "Debug" -> "Step Over" to go through every line, and tick boxes "Show registers" and "Show memory" and inspect them to verify loaded values, operations, results, everything. 

## F. Reflection
Working on this assignment gave me a much clearer picture of how x86-64 assembly operates, especially how registers, memory addresses, and instructions work together during execution. Memory stores data and reserved space across sections, registers hold values for fast processing, and instructions move or transform that data step by step

One of the main challenges was keeping track of exact operand sizes, register roles (like for 'DIV'), and checking values directly in SASM's register and memory views. I understood that assembly requires being explicit about sizes, memory locations, and every single step of a calculation.
