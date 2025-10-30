# Random Crystal App

This is a Crystal application that demonstrates the usage of the Shard package manager and external dependencies.

## Project Structure

- `shard.yml` - The project manifest file that defines dependencies and build targets
- `src/random_app_OvJf50.cr` - The main Crystal source file with a randomly generated name

## How to Run

1. First, install Crystal and Shards from https://crystal-lang.org/
2. Install dependencies using Shards:
   ```
   shards install
   ```
3. Run the application:
   ```
   crystal run src/random_app_OvJf50.cr
   ```
   Or build and run:
   ```
   crystal build src/random_app_OvJf50.cr
   ./random_app_OvJf50
   ```

## About Shards

Shards is Crystal's package manager. The `shard.yml` file defines:
- Project metadata (name, version)
- Dependencies (external libraries)
- Build targets (executables to create)

To add new dependencies, edit the `shard.yml` file and run `shards install` again.

## Features Demonstrated

The Crystal program demonstrates:
- Using standard library modules like JSON
- Creating serializable classes
- Working with time and random number generation
- Proper Crystal syntax and structure