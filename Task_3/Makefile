# ---------------------------------------------------------------------------
# Compiler and Assembler Configuration
# ---------------------------------------------------------------------------
NASM = nasm
GCC = gcc

# NASM configured for ELF output and optional ELF_TYPE macro definition.
NASM_FLAGS = -f elf -d ELF_TYPE

# GCC forced into 32-bit mode to ensure compatibility
# with NASM-generated  code.
GCC_FLAGS = -m32

# ---------------------------------------------------------------------------
# Directory Layout
# ---------------------------------------------------------------------------
SRC_DIR = src
BUILD_DIR = build
BIN_DIR = bin

# ---------------------------------------------------------------------------
# Source Files
# ---------------------------------------------------------------------------
ASM_IO_SRC = $(SRC_DIR)/asm_io.asm
TASK1_SRC  = $(SRC_DIR)/task_1.asm
TASK2A_SRC = $(SRC_DIR)/task_2a.asm
TASK2B_SRC = $(SRC_DIR)/task_2b.asm
TASK2C_SRC = $(SRC_DIR)/task_2c.asm
DRIVER_SRC = $(SRC_DIR)/driver.c

# ---------------------------------------------------------------------------
# Object Files
# ---------------------------------------------------------------------------
ASM_IO_OBJ = $(BUILD_DIR)/asm_io.o
TASK1_OBJ  = $(BUILD_DIR)/task_1.o
TASK2A_OBJ = $(BUILD_DIR)/task_2a.o
TASK2B_OBJ = $(BUILD_DIR)/task_2b.o
TASK2C_OBJ = $(BUILD_DIR)/task_2c.o
DRIVER_OBJ = $(BUILD_DIR)/driver.o

# ---------------------------------------------------------------------------
# Final Executable Targets
# ---------------------------------------------------------------------------
TASK1_BIN  = $(BIN_DIR)/task_1
TASK2A_BIN = $(BIN_DIR)/task_2a
TASK2B_BIN = $(BIN_DIR)/task_2b
TASK2C_BIN = $(BIN_DIR)/task_2c

# ---------------------------------------------------------------------------
# Default Build Target: Build all tasks
# ---------------------------------------------------------------------------
all: $(TASK1_BIN) $(TASK2A_BIN) $(TASK2B_BIN) $(TASK2C_BIN)

# ---------------------------------------------------------------------------
# Executable Build Rules
# Each task links its own assembly object with asm_io and the C driver.
# ---------------------------------------------------------------------------
$(TASK1_BIN): $(TASK1_OBJ) $(ASM_IO_OBJ) $(DRIVER_OBJ)
	mkdir -p $(BIN_DIR)
	$(GCC) $(GCC_FLAGS) $(DRIVER_OBJ) $(TASK1_OBJ) $(ASM_IO_OBJ) -o $@

$(TASK2A_BIN): $(TASK2A_OBJ) $(ASM_IO_OBJ) $(DRIVER_OBJ)
	mkdir -p $(BIN_DIR)
	$(GCC) $(GCC_FLAGS) $(DRIVER_OBJ) $(TASK2A_OBJ) $(ASM_IO_OBJ) -o $@

$(TASK2B_BIN): $(TASK2B_OBJ) $(ASM_IO_OBJ) $(DRIVER_OBJ)
	mkdir -p $(BIN_DIR)
	$(GCC) $(GCC_FLAGS) $(DRIVER_OBJ) $(TASK2B_OBJ) $(ASM_IO_OBJ) -o $@

$(TASK2C_BIN): $(TASK2C_OBJ) $(ASM_IO_OBJ) $(DRIVER_OBJ)
	mkdir -p $(BIN_DIR)
	$(GCC) $(GCC_FLAGS) $(DRIVER_OBJ) $(TASK2C_OBJ) $(ASM_IO_OBJ) -o $@

# ---------------------------------------------------------------------------
# Pattern Rule: Build any .asm file into an object file under build/
# ---------------------------------------------------------------------------
$(BUILD_DIR)/%.o: $(SRC_DIR)/%.asm
	mkdir -p $(BUILD_DIR)
	$(NASM) $(NASM_FLAGS) -I $(SRC_DIR)/ $< -o $@

# ---------------------------------------------------------------------------
# C Source Compilation
# ---------------------------------------------------------------------------
$(DRIVER_OBJ): $(DRIVER_SRC)
	mkdir -p $(BUILD_DIR)
	$(GCC) $(GCC_FLAGS) -c $< -o $@

# ---------------------------------------------------------------------------
# Clean: Remove all compiled objects and binaries
# ---------------------------------------------------------------------------
clean:
	rm -rf $(BUILD_DIR) $(BIN_DIR)
