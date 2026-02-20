# Makefile for Pascal-Zero Lexical Analyzer (A2)
# Compatible with Windows/Linux/macOS using flex and gcc

# Compiler and tools
LEX = flex
CC = gcc
CFLAGS = -Wall -g

# Target executable
TARGET = lexer

# Source files
LEX_SRC = pascalzero.l
LEX_OUT = lex.yy.c
HEADERS = tokens.h

# Default target
all: $(TARGET)

# Build the lexical analyzer
$(TARGET): $(LEX_OUT) $(HEADERS)
	$(CC) $(CFLAGS) -o $(TARGET) $(LEX_OUT)

# Generate C code from lex file
$(LEX_OUT): $(LEX_SRC)
	$(LEX) $(LEX_SRC)

# Test targets
test: $(TARGET)
	@echo "Running normal test cases..."
	@echo "========================================="
	@echo "Test 1: Basic declarations"
	@echo "========================================="
	./$(TARGET) < testcases/test1_basic.p0
	@echo ""
	@echo "========================================="
	@echo "Test 2: Operators and literals"
	@echo "========================================="
	./$(TARGET) < testcases/test2_operators.p0
	@echo ""
	@echo "========================================="
	@echo "Test 3: Keywords case insensitivity"
	@echo "========================================="
	./$(TARGET) < testcases/test3_keywords.p0
	@echo ""
	@echo "========================================="
	@echo "Test 4: Comments"
	@echo "========================================="
	./$(TARGET) < testcases/test4_comments.p0
	@echo ""
	@echo "========================================="
	@echo "Test 5: Comprehensive"
	@echo "========================================="
	./$(TARGET) < testcases/test5_comprehensive.p0

test-ambiguous: $(TARGET)
	@echo "Running ambiguous test cases..."
	@echo "========================================="
	@echo "Ambiguous Test 1: Identifier vs Keyword"
	@echo "========================================="
	./$(TARGET) < testcases/ambiguous1_id_keyword.p0
	@echo ""
	@echo "========================================="
	@echo "Ambiguous Test 2: Operator precedence"
	@echo "========================================="
	./$(TARGET) < testcases/ambiguous2_operators.p0
	@echo ""
	@echo "========================================="
	@echo "Ambiguous Test 3: String concatenation"
	@echo "========================================="
	./$(TARGET) < testcases/ambiguous3_strings.p0

# Clean build artifacts
clean:
	rm -f $(TARGET) $(TARGET).exe $(LEX_OUT) *.o

# Clean and rebuild
rebuild: clean all

# Help
help:
	@echo "Pascal-Zero Lexical Analyzer Makefile"
	@echo "======================================"
	@echo "Targets:"
	@echo "  all             - Build the lexical analyzer (default)"
	@echo "  test            - Run all normal test cases"
	@echo "  test-ambiguous  - Run ambiguous test cases"
	@echo "  clean           - Remove all generated files"
	@echo "  rebuild         - Clean and rebuild"
	@echo "  help            - Show this help message"
	@echo ""
	@echo "Usage:"
	@echo "  make              - Build the analyzer"
	@echo "  make test         - Run all tests"
	@echo "  ./lexer < file.p0 - Analyze a specific file"

.PHONY: all test test-ambiguous clean rebuild help
