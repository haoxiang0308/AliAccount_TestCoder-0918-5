-- Пакет для математических операций
package body Math_Package is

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

   -- Функция для возведения в степень (целочисленная)
   function Power(Base, Exponent : Integer) return Integer is
      Result : Integer := 1;
   begin
      for I in 1..Exponent loop
         Result := Result * Base;
      end loop;
      return Result;
   end Power;

end Math_Package;