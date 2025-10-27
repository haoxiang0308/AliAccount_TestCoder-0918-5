with Ada.Text_IO; use Ada.Text_IO;
with Math_Operations; use Math_Operations;

procedure Demo is
   Result : Float;
begin
   Put_Line("Math Operations Demo");
   
   -- Test addition
   Result := Add(5.0, 3.0);
   Put_Line("5 + 3 = " & Float'Image(Result));
   
   -- Test subtraction
   Result := Subtract(10.0, 4.0);
   Put_Line("10 - 4 = " & Float'Image(Result));
   
   -- Test multiplication
   Result := Multiply(6.0, 7.0);
   Put_Line("6 * 7 = " & Float'Image(Result));
   
   -- Test division
   Result := Divide(8.0, 2.0);
   Put_Line("8 / 2 = " & Float'Image(Result));
   
   -- Test power
   Result := Power(2.0, 3.0);
   Put_Line("2 ^ 3 = " & Float'Image(Result));
   
   -- Test square root
   Result := Square_Root(16.0);
   Put_Line("sqrt(16) = " & Float'Image(Result));
   
   -- Test error handling
   begin
      Result := Divide(5.0, 0.0);
   exception
      when Constraint_Error =>
         Put_Line("Error: Division by zero handled correctly");
   end;
   
   begin
      Result := Square_Root(-4.0);
   exception
      when Constraint_Error =>
         Put_Line("Error: Square root of negative number handled correctly");
   end;
   
   Put_Line("Demo completed successfully!");
end Demo;