package body Math_Pkg_qrkidCjnunl7 is

   function Add(A, B : Integer) return Integer is
   begin
      return A + B;
   end Add;
   
   function Subtract(A, B : Integer) return Integer is
   begin
      return A - B;
   end Subtract;
   
   function Multiply(A, B : Integer) return Integer is
   begin
      return A * B;
   end Multiply;
   
   function Divide(A, B : Integer) return Float is
   begin
      if B = 0 then
         raise Constraint_Error with "Division by zero";
      end if;
      return Float(A) / Float(B);
   end Divide;
   
   function Power(Base : Integer; Exponent : Natural) return Integer is
      Result : Integer := 1;
      Exp : Natural := Exponent;
      Base_Copy : Integer := Base;
   begin
      if Exp = 0 then
         return 1;
      end if;
      
      while Exp > 0 loop
         if Exp mod 2 = 1 then
            Result := Result * Base_Copy;
         end if;
         Base_Copy := Base_Copy * Base_Copy;
         Exp := Exp / 2;
      end loop;
      
      return Result;
   end Power;
   
   function Absolute_Value(Value : Integer) return Natural is
   begin
      if Value >= 0 then
         return Natural(Value);
      else
         return Natural(-Value);
      end if;
   end Absolute_Value;
   
   function Factorial(N : Natural) return Natural is
      Result : Natural := 1;
   begin
      for I in 1..N loop
         Result := Result * I;
      end loop;
      return Result;
   end Factorial;
   
   function Is_Prime(N : Natural) return Boolean is
   begin
      if N <= 1 then
         return False;
      elsif N = 2 then
         return True;
      elsif N mod 2 = 0 then
         return False;
      end if;
      
      for I in 3..Natural(Float(N)**0.5) loop
         if N mod I = 0 then
            return False;
         end if;
      end loop;
      
      return True;
   end Is_Prime;

end Math_Pkg_qrkidCjnunl7;