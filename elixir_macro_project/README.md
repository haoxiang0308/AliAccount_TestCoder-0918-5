# Elixir Compile-Time Information Macro

This project demonstrates an Elixir macro that captures and prints compile-time information, then saves it to a randomly named `.ex` file.

## Files in this project:

- `macro_example.ex`: Contains the main macro definition and example usage
- `test_macro.exs`: A test script to demonstrate the macro functionality
- `mix.exs`: Project configuration file for Mix (Elixir's build tool)

## The Macro

The `print_and_save_compile_info/0` macro in the `CompileInfoMacro` module:

1. Captures compile-time information including:
   - Current file path
   - Line number
   - Module name
   - Function name
   - Current timestamp

2. Generates a random filename using `:crypto.strong_rand_bytes/1`

3. Prints the compile-time information to stdout

4. Saves the information to a randomly named `.ex` file

5. Returns `nil` at runtime

## How to run

To run this project, you need to have Elixir installed. Then execute:

```bash
cd /workspace/elixir_macro_project
elixir test_macro.exs
```

This will:
1. Compile and run the test script
2. Trigger the macro at compile time
3. Print compile-time information to the console
4. Create one or more randomly named `.ex` files containing the compile-time information

## Example Output

When the macro is executed, you will see output similar to:

```
Compile-time information:
File: "/workspace/elixir_macro_project/macro_example.ex"
Line: 30
Module: ExampleModule
Function: :example_function
Timestamp: ~U[2023-06-15 10:30:45.123456Z]
Random filename: a1b2c3d4e5.ex
Compile-time information saved to a1b2c3d4e5.ex
```

And a file named something like `a1b2c3d4e5.ex` will be created with the compile-time information.