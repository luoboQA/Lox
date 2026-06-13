CC = gcc
CFLAGS = -Wall -Wextra -O2 -Wno-unused-parameter
LDFLAGS = -lm
BUILD_DIR = build

.PHONY: all clean clox run-clox test

all: clox

default: clox

clean:
	rm -rf $(BUILD_DIR)
	rm -f clox
	rm -f clox.exe

clox:
	mkdir -p $(BUILD_DIR)
	$(CC) c/*.c -o $(BUILD_DIR)/clox $(CFLAGS) $(LDFLAGS)
	@echo "C interpreter built: $(BUILD_DIR)/clox"
	@echo "Run with: ./$(BUILD_DIR)/clox"

run-clox: clox
	./$(BUILD_DIR)/clox

test: clox
	./$(BUILD_DIR)/clox test/empty_file.lox
	@echo "Test completed"

debug:
	mkdir -p $(BUILD_DIR)
	$(CC) c/*.c -o $(BUILD_DIR)/clox -g -Wall -Wextra $(LDFLAGS)
	@echo "Debug build complete: $(BUILD_DIR)/clox"