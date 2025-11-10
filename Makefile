CC = gcc
CFLAGS = -I src/dri/ -I src/lib/

SRC_DIR = src
BUILD_DIR = build
TARGET_DIR = bin

LIB_OBJS = $(BUILD_DIR)/lib/math.o $(BUILD_DIR)/lib/utils.o
SRC_FILES = $(SRC_DIR)/main.c $(SRC_DIR)/dri/driver.c
OBJ_FILES = $(patsubst $(SRC_DIR)/%.c, $(BUILD_DIR)/%.o, $(SRC_FILES))
TARGET = $(TARGET_DIR)/main

all: $(TARGET)

$(TARGET): $(OBJ_FILES) $(LIB_OBJS)
	@mkdir -p $(TARGET_DIR)
	$(CC) $(OBJ_FILES) $(LIB_OBJS) -o $@

$(BUILD_DIR)/%.o: $(SRC_DIR)/%.c
	@mkdir -p $(dir $@)
	$(CC) -c $< $(CFLAGS) -o $@

run:
	./$(TARGET)

clean:
	rm -rf $(BUILD_DIR)/dri/*.o $(BUILD_DIR)/*.o $(TARGET)
.PHONY: all clean run
