# How to Install and Run F#

## Installation

### On Ubuntu/Debian:
```bash
sudo apt-get update
sudo apt-get install -y curl
curl -sSL https://dot.net/v1/dotnet-install.sh | sudo bash /dev/stdin
sudo ln -sf /root/.dotnet/dotnet /usr/local/bin/dotnet
dotnet tool install -g Microsoft.dotnet-interactive
```

### On Windows:
Download and install from: https://dotnet.microsoft.com/download

### On macOS:
```bash
brew install --cask dotnet-sdk
```

## Running the Program

Once F# is installed, you can run the program in several ways:

### Method 1: Using .NET Interactive (Recommended)
```bash
dotnet fsi number_processor.fsx
```

### Method 2: Using F# Interactive directly
```bash
fsharpi number_processor.fsx
```

### Method 3: Compile and execute
```bash
fsharpc number_processor.fsx -o number_processor.exe
./number_processor.exe  # On Linux/Mac
# or
.\number_processor.exe  # On Windows
```

## Expected Output

When you run the program, you should see output similar to:
```
Processed numbers: Numbers: [1; 2; 3; 4; 5; 6; 7; 8; 9; 10; 15; 20; 25; 30]
Sum: 135
Average: 9.64
Max: 30
Min: 1
Even Count: 7
Odd Count: 7
Results saved to: abc123xyz7.txt
```

And a text file with a random name (like `abc123xyz7.txt`) will be created in the same directory containing the same processed number statistics.