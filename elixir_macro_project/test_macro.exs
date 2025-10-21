# Test the compile info macro
Code.require_file("macro_example.ex")

# This will trigger the macro at compile time and print information
defmodule TestModule do
  require CompileInfoMacro
  
  def test_function do
    IO.puts("Inside test function")
    CompileInfoMacro.print_and_save_compile_info()
  end
  
  defmacro test_macro do
    IO.puts("Inside macro definition")
    CompileInfoMacro.print_and_save_compile_info()
    quote do
      :test_result
    end
  end
end

# Use the macro
TestModule.test_function()
result = TestModule.test_macro()
IO.puts("Macro result: #{inspect(result)}")

# List files in the directory to see the randomly named files created
random_files = Path.wildcard("*.ex") -- ["macro_example.ex", "test_macro.exs", "mix.exs"]
IO.puts("\nRandomly named files created:")
Enum.each(random_files, fn file -> 
  IO.puts("- #{file}")
end)