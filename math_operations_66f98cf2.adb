package body Math_Pkg is
   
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
      Abs_Exponent : Natural := Natural(abs Integer(Exponent));
   begin
      for I in 1 .. Abs_Exponent loop
         Result := Result * Base;
      end loop;
      
      if Exponent < 0.0 then
         return 1.0 / Result;
      else
         return Result;
      end if;
   end Power;
   
   function Square_Root(Value : Float) return Float is
      X : Float := Value;
      Tolerance : constant Float := 0.0001;
      Iteration : Natural := 0;
      Max_Iterations : constant Natural := 100;
   begin
      if Value < 0.0 then
         raise Constraint_Error with "Square root of negative number";
      end if;
      
      while Iteration < Max_Iterations loop
         if abs(X * X - Value) < Tolerance then
            exit;
         end if;
         X := (X + Value / X) / 2.0;
         Iteration := Iteration + 1;
      end loop;
      
      return X;
   end Square_Root;
   
   function Max(A, B : Float) return Float is
   begin
      if A > B then
         return A;
      else
         return B;
      end if;
   end Max;
   
   function Min(A, B : Float) return Float is
   begin
      if A < B then
         return A;
      else
         return B;
      end if;
   end Min;

end Math_Pkg;