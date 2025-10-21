.section .text
.global add_numbers

# Function: add_numbers
# Parameters: Two integers in %rdi and %rsi (first and second arguments)
# Returns: Sum in %rax
add_numbers:
    movq %rdi, %rax    # Move first argument to %rax
    addq %rsi, %rax    # Add second argument to %rax
    ret                # Return with sum in %rax