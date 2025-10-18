package body Rlvtkrvjfo is
   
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
   
   function Power(A : Integer; B : Natural) return Integer is
      Result : Integer := 1;
      Exp : Natural := B;
      Base : Integer := A;
   begin
      while Exp > 0 loop
         if Exp mod 2 = 1 then
            Result := Result * Base;
         end if;
         Base := Base * Base;
         Exp := Exp / 2;
      end loop;
      return Result;
   end Power;
   
   function Absolute_Value(A : Integer) return Integer is
   begin
      if A >= 0 then
         return A;
      else
         return -A;
      end if;
   end Absolute_Value;
   
   function Factorial(N : Natural) return Natural is
      Result : Natural := 1;
      I : Natural := 1;
   begin
      while I <= N loop
         Result := Result * I;
         I := I + 1;
      end loop;
      return Result;
   end Factorial;
   
   function Max(A, B : Integer) return Integer is
   begin
      if A > B then
         return A;
      else
         return B;
      end if;
   end Max;
   
   function Min(A, B : Integer) return Integer is
   begin
      if A < B then
         return A;
      else
         return B;
      end if;
   end Min;
   
   function Is_Prime(N : Natural) return Boolean is
   begin
      if N <= 1 then
         return False;
      elsif N = 2 then
         return True;
      elsif N mod 2 = 0 then
         return False;
      else
         for I in 3 .. Natural'Last loop
            if I * I > N then
               exit;
            end if;
            if N mod I = 0 then
               return False;
            end if;
            if I = 999999 then  -- Prevent infinite loop for very large numbers
               exit;
            end if;
         end loop;
         return True;
      end if;
   end Is_Prime;

end Rlvtkrvjfo;