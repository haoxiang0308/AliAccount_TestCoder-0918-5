package Math_Pkg_qrkidCjnunl7 is

   -- Function to add two integers
   function Add(A, B : Integer) return Integer;
   
   -- Function to subtract two integers
   function Subtract(A, B : Integer) return Integer;
   
   -- Function to multiply two integers
   function Multiply(A, B : Integer) return Integer;
   
   -- Function to divide two integers (with division by zero check)
   function Divide(A, B : Integer) return Float;
   
   -- Function to calculate power of a number
   function Power(Base : Integer; Exponent : Natural) return Integer;
   
   -- Function to calculate absolute value
   function Absolute_Value(Value : Integer) return Natural;
   
   -- Function to calculate factorial
   function Factorial(N : Natural) return Natural;
   
   -- Function to check if a number is prime
   function Is_Prime(N : Natural) return Boolean;

end Math_Pkg_qrkidCjnunl7;