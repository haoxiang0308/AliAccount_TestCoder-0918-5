defmodule CompileInfoMacro do
  defmacro print_and_save_compile_info do
    # Get compile-time information
    file = __CALLER__.file
    line = __CALLER__.line
    module = __CALLER__.module
    function = elem(__CALLER__.function || {:undefined, 0}, 0)
    
    # Generate random filename
    random_name = :crypto.strong_rand_bytes(10) |> Base.encode16(case: :lower)
    filename = "#{random_name}.ex"
    
    # Compile-time information to save
    compile_info = %{
      file: file,
      line: line,
      module: module,
      function: function,
      timestamp: DateTime.utc_now(),
      random_filename: filename
    }
    
    # Print compile-time information
    IO.puts("Compile-time information:")
    IO.puts("File: #{inspect(compile_info.file)}")
    IO.puts("Line: #{compile_info.line}")
    IO.puts("Module: #{inspect(compile_info.module)}")
    IO.puts("Function: #{inspect(compile_info.function)}")
    IO.puts("Timestamp: #{compile_info.timestamp}")
    IO.puts("Random filename: #{compile_info.random_filename}")
    
    # Create content for the random file
    file_content = """
    # Compile-time information saved at #{compile_info.timestamp}
    # Generated from module: #{inspect(compile_info.module)}
    # At file: #{inspect(compile_info.file)}
    # At line: #{compile_info.line}
    # In function: #{inspect(compile_info.function)}
    
    defmodule SavedCompileInfo do
      def get_info do
        unquote(Macro.escape(compile_info))
      end
    end
    """
    
    # Write the information to the randomly named file
    File.write!(filename, file_content)
    IO.puts("Compile-time information saved to #{filename}")
    
    # Return nil as the macro's runtime value
    quote do
      nil
    end
  end
end

# Example usage
defmodule ExampleModule do
  require CompileInfoMacro
  
  def example_function do
    CompileInfoMacro.print_and_save_compile_info()
    :ok
  end
  
  defmacro example_macro do
    CompileInfoMacro.print_and_save_compile_info()
    quote do
      :macro_result
    end
  end
end