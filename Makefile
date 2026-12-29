# Compiler and flags
CC = gcc
CFLAGS =   -Wall -g 
delay = 6

# Directories
SRC_DIR = src
BUILD_DIR = build
BUILD_DIR_BIN = $(BUILD_DIR)/bin
INC_DIR = include
FRAMES_DIR = frames

# Automatically find all .c files in the src directory
SRCS = $(wildcard $(SRC_DIR)/*.c)

# Object and assembly files
OBJS = $(patsubst $(SRC_DIR)/%.c, $(BUILD_DIR)/%.o, $(SRCS))
ASMS = $(patsubst $(SRC_DIR)/%.c, $(BUILD_DIR_BIN)/%.s, $(SRCS))

# Output executable
TARGET = $(BUILD_DIR)/program
output = triangle
PALETTE = palette.png

# Default target (build the program and generate assembly files)
all: $(TARGET) $(ASMS)

# Link object files into an executable
$(TARGET): $(OBJS)
	$(CC) $(CFLAGS) -o $(TARGET) $(OBJS) -lm

# Compile .c files into .o files
$(BUILD_DIR)/%.o: $(SRC_DIR)/%.c | $(BUILD_DIR)
	$(CC) $(CFLAGS) -I$(INC_DIR) -c $< -o $@ -lm

# Generate assembly (.s) files in the build/bin directory
$(BUILD_DIR_BIN)/%.s: $(SRC_DIR)/%.c | $(BUILD_DIR_BIN)
	$(CC) $(CFLAGS) -S -I$(INC_DIR) $< -o $@

# Create the build directory if it doesn't exist
$(BUILD_DIR):
	mkdir -p $(BUILD_DIR)

# Create the build/bin directory if it doesn't exist
$(BUILD_DIR_BIN):
	mkdir -p $(BUILD_DIR_BIN)

# Create a tags for VIM
tags: 
	ctags -R .

# Run the compiled program
run: $(TARGET)
	./$(TARGET)

# Generate PPM frames
frames: $(TARGET)
	rm -f $(FRAMES_DIR)/*.ppm
	mkdir -p $(FRAMES_DIR)
	./$(TARGET) --gif

# Generate global palette
$(PALETTE): frames
	rm -f $(PALETTE)
	magick $(FRAMES_DIR)/*001.ppm \
		-append \
		-colors 256 \
		$(PALETTE)

# Generate GIF
gif: $(PALETTE)
	rm -f $(output).gif
	magick -delay $(delay) -loop 0 \
		$(FRAMES_DIR)/*.ppm \
		+dither \
		-remap $(PALETTE) \
		$(output).gif

webp: frames
	rm -f $(output).webp
	magick -delay $(delay) -loop 0 \
		$(FRAMES_DIR)/*.ppm \
		-define webp:lossless=true \
		$(output).webp

# Explicitly callable cleanup
clear_pics:
	rm -f $(FRAMES_DIR)/*.ppm 
	rm -f $(output).*
	rm -f $(PALETTE)

.PHONY: frames gif clear_gif

# Clean build artifacts (but keep the build directories)
clear:
	rm -f $(BUILD_DIR)/*.o $(TARGET)
	rm -f $(BUILD_DIR_BIN)/*.s

# Phony targets (prevent conflicts with actual filenames)
.PHONY: all tags run clear 
