# ass_os_worksheet1_v2

# README.md – Worksheet 1 (Assembler Programming, Loops, Calling C, and Makefile)
Operating Systems – UFCFWK-15-2  
Worksheet 1 – Submission  

Student: Omran2.omran@live.uwe.ac.uk

---

## 1. Overview

This worksheet introduces the foundational concepts required for low-level programming on x86 systems, forming the basis for later OS development tasks.

The work covers:

- Calling assembler functions from C  
- Writing assembler routines that perform integer arithmetic  
- Translating C loops and conditionals into assembler  
- Implementing interactive console programs in assembler  
- Using make to build multi-file assembler/C projects  
- Capturing build and execution evidence via screenshots  

This README includes:

- A task-by-task explanation  
- Build and run instructions  
- Screenshot-based evidence of correctness  
- Explanations of implementation design and rationale  
- Extracted terminal logs for transparency  

---

# 2. Repo Cloning from GitLab

The project can be cloned from the UWE GitLab server using HTTPS authentication.

### Command

git clone https://gitlab.uwe.ac.uk/o2-omran/ass_os_worksheet1_v2.git


The repository is also publicly available from:

https://github.com/Omran503/ass_os_worksheet1_v2.git


### Screenshot Evidence

| Description | Screenshot |
|------------|------------|
| Git clone + authentication prompt | ![](screenshots/image_1.png) |
| Clone completed successfully | ![](screenshots/image_2.png) |

---

# 3. Project Structure

ass_os_worksheet1_v2/
│ README.md
│ screenshots/
│
├── Task_1/
│ └── src/
│ ├── asm_io.asm
│ ├── asm_io.inc
│ ├── task_1.asm
│ ├── driver.c
│ └── (generated object files)
│
├── Task_2/
│ └── src/
│ ├── asm_io.asm
│ ├── asm_io.inc
│ ├── task_2a.asm
│ ├── task_2b.asm
│ ├── task_2c.asm
│ └── driver.c
│
└── Task_3/
├── Makefile
└── src/
├── asm_io.asm
├── asm_io.inc
├── task_1.asm
├── task_2a.asm
├── task_2b.asm
├── task_2c.asm
└── driver.c


---

# 4. Task 1 – Basic Assembler Program

### Goal

Implement the assembler program that:

- Defines `asm_main`
- Adds two integers stored in memory  
- Returns result to a C `main()`  
- Uses `print_int` via `asm_io`

---

## 4.1 Navigating to Task 1

| Screenshot | Description |
|-----------|-------------|
| ![](screenshots/image_3.png) | Navigating into repo and Task_1 |
| ![](screenshots/image_4.png) | Viewing Task_1/src contents |

---

## 4.2 Building the Program

Build commands:

nasm -f elf -d ELF_TYPE asm_io.asm -o asm_io.o

nasm -f elf task_1.asm -o task_1.o

gcc -m32 -c driver.c -o driver.o

gcc -m32 driver.o task_1.o asm_io.o -o task_1


### Screenshot Evidence

| Screenshot | Description |
|-----------|-------------|
| ![](screenshots/image_5.png) | All compilation steps executed |
| ![](screenshots/image_6.png) | Executable `task_1` generated |

---

## 4.3 Running the Program

### Command

./task_1


### Screenshot

| Output |
|--------|
| ![](screenshots/image_7.png) |

Result: **21** printed correctly.

---

# 5. Task 2 – Loops, Conditionals & Arrays

Subtasks:

- **task_2a.asm** – name input + repeated welcome message  
- **task_2b.asm** – initialize array 1..100, compute sum  
- **task_2c.asm** – sum numbers in a user-specified valid range  

---

# 5.1 Task 2A – Welcome Message with Input Validation

## 5.1.1 Building

| Screenshot |
|-----------|
| ![](screenshots/image_8.png) |

Build commands:

nasm -f elf asm_io.asm -o asm_io.o

nasm -f elf task_2a.asm -o task_2a.o

gcc -m32 -c driver.c -o driver.o

gcc -m32 driver.o task_2a.o asm_io.o -o task_2a

 
| Screenshot |
|-----------|
| ![](screenshots/image_9.png) |
| ![](screenshots/image_10.png) |

---

## 5.1.2 Running (Invalid and Valid Inputs)

### Invalid (<50)
![](screenshots/image_11.png)

### Valid (55) – repeated output
![](screenshots/image_12.png)

### Invalid (>100)
![](screenshots/image_13.png)

---

# 5.2 Task 2B – Initialize Array 1..100 and Compute Sum

## 5.2.1 Building

| Screenshot |
|-----------|
| ![](screenshots/image_14.png) |
| ![](screenshots/image_15.png) |

---

## 5.2.2 Running

![](screenshots/image_16.png)

Output confirms:

- Array printed  
- Sum = **5050**

---

# 5.3 Task 2C – Sum of Range with Validation

## 5.3.1 Building

| Screenshot |
|-----------|
| ![](screenshots/image_17.png) |
| ![](screenshots/image_18.png) |

---

## 5.3.2 Running with Various Inputs

### Invalid (<1)
![](screenshots/image_19.png)

### Invalid (>100)
![](screenshots/image_20.png)

### Valid (10 → 90)
![](screenshots/image_21.png)

### Valid (60 → 99)
![](screenshots/image_22.png)

---

# 6. Task 3 – Makefile Build Automation

### Goal

Implement a Makefile that:

- Builds all tasks  
- Generates `bin/` and `build/`  
- Provides `clean` target  

---

## 6.1 Running `make`

![](screenshots/image_23.png)

The Makefile correctly:

- Creates build directories  
- Assembles all `.asm` files  
- Compiles `.c` files  
- Produces executables  

---

## 6.2 Verifying Build Artifacts

![](screenshots/image_24.png)

![](screenshots/image_25.png)

---

## 6.3 Running Programs from `bin/`

### task_1
![](screenshots/image_25.png)

### task_2a
![](screenshots/image_26.png)

### task_2b
![](screenshots/image_27.png)

### task_2c
![](screenshots/image_28.png)

---

## 6.4 Cleaning the Build

![](screenshots/image_29.png)

![](screenshots/image_30.png)

---

# 7. Design Decisions & Rationale

### Separate Assembler Modules
- Easier debugging  
- Reusable I/O routines  
- Cleaner organisation  

### Task-Based Repository Structure
- Matches worksheet expectations  
- Enables independent marking  

### Using Make (Task 3)
- Automates repetitive commands  
- Reduces user error  
- Guarantees reproducibility  

---

# 8. Conclusion

This submission fully implements:

- **Task 1** – Basic assembler routine + C integration  
- **Task 2** – Threeassembler programs (loops, arrays, input validation)  
- **Task 3** – Fully automated Makefile system  

All tasks were validated using screenshots and terminal logs.  
This completes the requirements for Worksheet 1 (v2).

---
