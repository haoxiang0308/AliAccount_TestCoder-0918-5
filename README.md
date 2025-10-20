# Elixir Compile-Time Information Macro

This project contains an Elixir macro that captures and prints compile-time information, then saves it to a randomly named `.ex` file.

## What the Macro Does

The `CompileInfoMacro.print_and_save_compile_info/0` macro:

1. Captures compile-time information including:
   - File name where the macro is called
   - Module name
   - Function name and arity
   - Line number
   - Timestamp
   - Node name

2. Prints this information to the console at compile time

3. Saves the information to a randomly named `.ex` file (format: `compile_info_[random_chars].ex`)

## Files

- `compile_info_macro.ex`: Contains the macro definition and example usage
- `compile_info_[random_chars].ex`: Generated file with compile-time information

## Example Output

When you compile the module, you'll see output like:
```
Compile-time information:
File: "/workspace/compile_info_macro.ex"
Module: TestCompileInfo
Function: {:test_function, 0}
Line: 68
Timestamp: "2025-10-20 15:46:13.804527Z"
Node: :nonode@nohost
Compile-time information saved to: compile_info_0a2c2665b24d9d2e.ex
```

The randomly named file will contain the structured data in Elixir format.