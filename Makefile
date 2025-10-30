# Define the executable name variable
EXECUTABLE_NAME = myapp

# Generate a random filename and save the executable name to it
save_random:
	@RANDOM_FILE=$$(mktemp --suffix=.txt); \
	echo "$(EXECUTABLE_NAME)" > $$RANDOM_FILE; \
	echo "Saved executable name to random file: $$RANDOM_FILE"

# Default target
all:
	@echo "Executable name is: $(EXECUTABLE_NAME)"