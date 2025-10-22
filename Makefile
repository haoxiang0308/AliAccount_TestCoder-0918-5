# Makefile for C++ project
CXX = g++
CXXFLAGS = -Wall -Wextra -std=c++17
SRCDIR = src
OBJDIR = obj
BINDIR = bin
TESTDIR = test

# Find all source files
SOURCES = $(wildcard $(SRCDIR)/*.cpp)
OBJECTS = $(SOURCES:$(SRCDIR)/%.cpp=$(OBJDIR)/%.o)
TARGET = $(BINDIR)/main
TEST_TARGET = $(BINDIR)/test

.PHONY: all build test clean

# Default target
all: build

# Build target
build: $(TARGET)

# Create directories
$(OBJDIR) $(BINDIR):
	mkdir -p $@

# Compile source files to object files
$(OBJDIR)/%.o: $(SRCDIR)/%.cpp | $(OBJDIR)
	$(CXX) $(CXXFLAGS) -c $< -o $@

# Link object files to create executable
$(TARGET): $(OBJECTS) | $(BINDIR)
	$(CXX) $(OBJECTS) -o $(TARGET)

# Test target (example - assumes you have test files)
test: $(TEST_TARGET)
	./$(TEST_TARGET)

# Create test executable (example)
$(TEST_TARGET): $(OBJECTS) $(wildcard $(TESTDIR)/*.cpp) | $(BINDIR)
	$(CXX) $(CXXFLAGS) $(OBJECTS) $(TESTDIR)/*.cpp -o $(TEST_TARGET)

# Clean target
clean:
	rm -rf $(OBJDIR) $(BINDIR)