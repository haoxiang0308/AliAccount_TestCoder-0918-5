# F# Number Processing Program

This directory contains an F# program that processes a list of numbers and saves the results to a file with a random name.

## Files

- `number_processor.fsx`: The main F# script that processes numbers and saves to a random filename
- `RUN_INSTRUCTIONS.md`: Instructions on how to run the program

## Program Details

The F# program:
1. Defines a list of numbers to process
2. Calculates various statistics (sum, average, max, min, even/odd counts)
3. Generates a random filename (10 random characters + .txt extension)
4. Saves the processed results to the randomly named file
5. Prints the results and filename to the console

## How to Run

To run this F# program, you'll need to have F# installed on your system. Here are the common ways:

### Option 1: Using F# Interactive (FSI)
```bash
fsharpi number_processor.fsx
```

### Option 2: Using .NET SDK
```bash
dotnet fsi number_processor.fsx
```

### Option 3: Compile and run
```bash
fsharpc number_processor.fsx -o number_processor.exe
./number_processor.exe
```

After running the program, you'll find a text file with a random name in the current directory containing the processed number statistics.