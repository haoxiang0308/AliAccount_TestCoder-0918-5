-- Тело пакета математических операций
package body Math_Pkg is
   -- Функция для сложения двух чисел
   function Add(A, B : Integer) return Integer is
   begin
      return A + B;
   end Add;
   
   -- Функция для вычитания двух чисел
   function Subtract(A, B : Integer) return Integer is
   begin
      return A - B;
   end Subtract;
   
   -- Функция для умножения двух чисел
   function Multiply(A, B : Integer) return Integer is
   begin
      return A * B;
   end Multiply;
   
   -- Функция для деления двух чисел
   function Divide(A, B : Integer) return Float is
   begin
      if B = 0 then
         raise Constraint_Error with "Division by zero";
      end if;
      return Float(A) / Float(B);
   end Divide;
   
   -- Функция для возведения в степень
   function Power(Base, Exponent : Integer) return Integer is
      Result : Integer := 1;
      Exp : Integer := Exponent;
   begin
      if Exp < 0 then
         raise Constraint_Error with "Negative exponent not supported";
      end if;
      
      for I in 1..Exp loop
         Result := Result * Base;
      end loop;
      return Result;
   end Power;
   
   -- Функция для вычисления факториала
   function Factorial(N : Integer) return Integer is
      Result : Integer := 1;
   begin
      if N < 0 then
         raise Constraint_Error with "Factorial of negative number is not defined";
      end if;
      
      for I in 1..N loop
         Result := Result * I;
      end loop;
      return Result;
   end Factorial;
   
   -- Функция для вычисления квадратного корня (приближённо)
   function Sqrt(N : Integer) return Float is
      X : Float := Float(N);
      Y : Float := 1.0;
      Precision : constant Float := 0.00001;
   begin
      if N < 0 then
         raise Constraint_Error with "Square root of negative number is not defined";
      end if;
      
      while (X - Y) > Precision loop
         X := (X + Y) / 2.0;
         Y := Float(N) / X;
      end loop;
      return X;
   end Sqrt;
end Math_Pkg;