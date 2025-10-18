defmodule TestModule do
  require MacroInfo

  def test_function do
    MacroInfo.print_compile_info()
    IO.puts("This is the test function after calling the macro")
  end
end