# Elixir Compile-Time Information Macro

This project demonstrates an Elixir macro that prints compile-time information and saves it to randomly named .ex files.

## Files

- `compile_info_macro.ex`: Contains the macro definition
- `test_compile_info.exs`: A test file demonstrating the macro usage
- Randomly named .ex files: Generated during compilation containing compile-time information

## Macro Functions

### `print_compile_info/0`
A macro that:
- Captures compile-time information (module, file, line, timestamp, etc.)
- Prints the information to the console during compilation
- Saves the information to a randomly named .ex file

### `print_compile_info_with_code/1`
A macro that:
- Captures compile-time information (module, file, line, timestamp, etc.)
- Prints the information to the console during compilation
- Saves the information and provided code block to a randomly named .ex file
- Executes the provided code block

## How It Works

The macros use Elixir's `__CALLER__` to access compile-time information such as:
- The calling module (`__CALLER__.module`)
- The source file (`__CALLER__.file`)
- The line number (`__CALLER__.line`)

A random suffix is generated using `:rand.uniform(999999)` combined with a timestamp to ensure unique filenames.

The information is saved to a randomly named file in the format: `compile_info_{timestamp}_{random_suffix}.ex`

## Usage

To use the macros, simply require the `CompileInfoMacro` module and call the desired macro:

```elixir
defmodule TestModule do
  require CompileInfoMacro
  
  # Print and save compile-time information
  CompileInfoMacro.print_compile_info()
  
  # Print and save compile-time information with a code block
  CompileInfoMacro.print_compile_info_with_code(
    IO.puts("This runs at compile time!")
  )
end
```
# PowerShell Script for Getting Process List

This project also includes a PowerShell script that gets a list of processes and saves it to a file with a random name.

## Files

- `get_processes.ps1`: PowerShell script to get list of processes and save to a file with random name
- `get_processes_bash.sh`: Bash script that demonstrates the same functionality on Linux systems

## PowerShell Script Functionality

The PowerShell script:
- Generates a random filename using `[System.IO.Path]::GetRandomFileName()`
- Gets the list of processes using `Get-Process`
- Saves the process list to a text file with the random name
- Outputs the name of the file where the process list was saved

## Bash Script Functionality

The Bash script:
- Generates a random filename using `mktemp`
- Gets the list of processes using `ps aux`
- Saves the process list to a text file with the random name
- Outputs the name of the file where the process list was saved
