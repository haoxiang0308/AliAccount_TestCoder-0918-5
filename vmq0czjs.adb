package body Math_Operations is
   
   function Add(A, B : Float) return Float is
   begin
      return A + B;
   end Add;
   
   function Subtract(A, B : Float) return Float is
   begin
      return A - B;
   end Subtract;
   
   function Multiply(A, B : Float) return Float is
   begin
      return A * B;
   end Multiply;
   
   function Divide(A, B : Float) return Float is
   begin
      if B = 0.0 then
         raise Constraint_Error with "Division by zero";
      end if;
      return A / B;
   end Divide;
   
   function Power(Base, Exponent : Float) return Float is
      Result : Float := 1.0;
      Abs_Exponent : Float := Exponent;
   begin
      if Exponent = 0.0 then
         return 1.0;
      elsif Exponent < 0.0 then
         Abs_Exponent := -Exponent;
      end if;
      
      -- Integer exponent calculation
      for I in 1 .. Integer(Abs_Exponent) loop
         Result := Result * Base;
      end loop;
      
      -- Handle negative exponents
      if Exponent < 0.0 then
         Result := 1.0 / Result;
      end if;
      
      return Result;
   end Power;
   
   function Square_Root(Value : Float) return Float is
      X : Float := Value;
      Tolerance : constant Float := 0.0001;
      Temp : Float;
   begin
      if Value < 0.0 then
         raise Constraint_Error with "Square root of negative number";
      elsif Value = 0.0 then
         return 0.0;
      end if;
      
      loop
         Temp := X;
         X := 0.5 * (X + Value / X);  -- Newton's method
         exit when (X - Temp) < Tolerance and then (Temp - X) < Tolerance;
      end loop;
      
      return X;
   end Square_Root;
   
   function Absolute_Value(Value : Float) return Float is
   begin
      if Value < 0.0 then
         return -Value;
      else
         return Value;
      end if;
   end Absolute_Value;

end Math_Operations;