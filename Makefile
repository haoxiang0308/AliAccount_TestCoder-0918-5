# Makefile for C++ project

# Compiler
CXX = g++

# Compiler flags
CXXFLAGS = -Wall -Wextra -std=c++17 -O2

# Directories
SRCDIR = src
OBJDIR = obj
BINDIR = bin

# Source files (assuming they are in src directory)
SOURCES = $(wildcard $(SRCDIR)/*.cpp)
OBJECTS = $(SOURCES:$(SRCDIR)/%.cpp=$(OBJDIR)/%.o)
TARGET = $(BINDIR)/main

# Test files
TEST_SOURCES = $(wildcard $(SRCDIR)/*_test.cpp)
TEST_TARGET = $(BINDIR)/test

.PHONY: all build test clean

# Default target
all: build

# Build target
build: $(TARGET)

# Create directories if they don't exist
$(OBJDIR):
	mkdir -p $(OBJDIR)

$(BINDIR):
	mkdir -p $(BINDIR)

# Compile the main executable
$(TARGET): $(OBJECTS) | $(BINDIR)
	$(CXX) $(OBJECTS) -o $(TARGET)

# Compile object files
$(OBJDIR)/%.o: $(SRCDIR)/%.cpp | $(OBJDIR)
	$(CXX) $(CXXFLAGS) -c $< -o $@

# Build and run tests
test: $(TEST_TARGET)
	@echo "Running tests..."
	./$(TEST_TARGET)

# Build test executable
$(TEST_TARGET): $(OBJECTS) $(filter-out $(OBJDIR)/main.o, $(OBJECTS:$(SRCDIR)/%.cpp=$(OBJDIR)/%_test.o)) | $(BINDIR)
	$(CXX) $(CXXFLAGS) $(OBJECTS) $(filter-out $(OBJDIR)/main.o, $(OBJECTS:$(SRCDIR)/%.cpp=$(OBJDIR)/%_test.o)) -o $(TEST_TARGET)

# Clean build artifacts
clean:
	rm -rf $(OBJDIR) $(BINDIR)
	@echo "Build artifacts cleaned."

# Rebuild everything
rebuild: clean build