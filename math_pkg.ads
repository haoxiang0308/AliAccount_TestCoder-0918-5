-- Спецификация пакета математических операций
package Math_Pkg is
   -- Функция для сложения двух чисел
   function Add(A, B : Integer) return Integer;
   
   -- Функция для вычитания двух чисел
   function Subtract(A, B : Integer) return Integer;
   
   -- Функция для умножения двух чисел
   function Multiply(A, B : Integer) return Integer;
   
   -- Функция для деления двух чисел
   function Divide(A, B : Integer) return Float;
   
   -- Функция для возведения в степень
   function Power(Base, Exponent : Integer) return Integer;
   
   -- Функция для вычисления факториала
   function Factorial(N : Integer) return Integer;
   
   -- Функция для вычисления квадратного корня (приближённо)
   function Sqrt(N : Integer) return Float;
end Math_Pkg;