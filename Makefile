# ====== Config ======
CC      := cc
INCLUDE_DIR := include
CFLAGS  := -Wall -Wextra -Werror -std=c11 -O2 -MMD -MP -I$(INCLUDE_DIR)

# Linker flags (directories, rpath, etc.)
LDFLAGS :=

# Libraries to link against (e.g. -lm -lpthread)
LDLIBS :=

SRC_DIR := src
BUILD_DIR := build
TARGET := app

# ====== Sources ======
# Escape spaces in filenames so make doesn't split them
SRC := $(shell find $(SRC_DIR) -name '*.c' -print | sed 's/ /\\ /g')
OBJ := $(patsubst $(SRC_DIR)/%.c,$(BUILD_DIR)/%.o,$(SRC))
DEP := $(OBJ:.o=.d)

# ====== Default target ======
all: $(BUILD_DIR)/$(TARGET)

# ====== Link ======
$(BUILD_DIR)/$(TARGET): $(OBJ)
	@mkdir -p $(dir $@)
	$(CC) $(OBJ) -o $@ $(LDFLAGS) $(LDLIBS)

# ====== Compile ======
$(BUILD_DIR)/%.o: $(SRC_DIR)/%.c
	@mkdir -p $(dir $@)
	$(CC) $(CFLAGS) -c $< -o $@

# ====== Dependencies ======
-include $(DEP)

# ====== Compile Commands ======
compile_commands.json:
	bear -- $(MAKE)

# ====== Clean ======
clean:
	rm -rf $(BUILD_DIR) compile_commands.json

# ====== Phony ======
.PHONY: all clean compile_commands.json
