defmodule Greeting do
  @doc """
  Generates a greeting message
  """
  def hello(name) do
    "Hello, #{name}!"
  end

  def hello do
    "Hello, World!"
  end
end