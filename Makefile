# Makefile for C++ project

EXECUTABLE = my_program
CXX = g++
CXXFLAGS = -std=c++11 -Wall -Wextra -g
SRCDIR = src
INCDIR = include
BINDIR = bin
TESTDIR = test

# Create directories if they don't exist
$(shell mkdir -p $(BINDIR))

# Define source files
SOURCES = $(wildcard $(SRCDIR)/*.cpp)
OBJECTS = $(SOURCES:$(SRCDIR)/%.cpp=$(BINDIR)/%.o)
TARGET = $(BINDIR)/main
TEST_TARGET = $(BINDIR)/test

# Build target
build: $(TARGET)

# Link object files to create executable
$(TARGET): $(OBJECTS)
	$(CXX) $(OBJECTS) -o $@

# Compile source files to object files
$(BINDIR)/%.o: $(SRCDIR)/%.cpp
	$(CXX) $(CXXFLAGS) -I$(INCDIR) -c $< -o $@

# Test target
test: $(TEST_TARGET)
	@echo "Running tests..."
	./$(TEST_TARGET)

# Build test executable
$(TEST_TARGET): $(BINDIR)/test.o $(OBJECTS)
	$(CXX) $(CXXFLAGS) -I$(INCDIR) $(BINDIR)/test.o $(OBJECTS) -o $@

$(BINDIR)/test.o: test.cpp
	$(CXX) $(CXXFLAGS) -I$(INCDIR) -c $< -o $(BINDIR)/test.o

# Clean target
clean:
	rm -f $(BINDIR)/*.o $(TARGET) $(TEST_TARGET)
	@echo "Build artifacts cleaned."

# Save executable name to random file
random_name:
	@echo "$(EXECUTABLE)" > random_name_$$(date +%s%N).txt
	@echo "Executable name saved to random file"

# Phony targets
.PHONY: build test clean random_name