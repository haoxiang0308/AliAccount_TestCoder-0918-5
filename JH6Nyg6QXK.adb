with Ada.Text_IO; use Ada.Text_IO;
with Ada.Integer_Text_IO;
with Ada.Float_Text_IO;
with Ada.Numerics.Float_Random;
with Ada.Calendar;
with Ada.Calendar.Formatting;

procedure Parallel_Message_Task is
   task type Message_Task;
   
   task body Message_Task is
      Rand_Gen : Ada.Numerics.Float_Random.Generator;
      Rand_Num : Float;
      Task_Id  : Integer;
   begin
      -- Initialize random number generator
      Rand_Gen := Ada.Numerics.Float_Random.Random;
      Rand_Num := Ada.Numerics.Float_Random.Random(Rand_Gen);
      Task_Id := Integer(Rand_Num * 1000.0);
      
      for I in 1..5 loop
         Put_Line("Task " & Integer'Image(Task_Id) & " - Message " & Integer'Image(I));
         delay 0.1; -- Small delay to allow other tasks to run
      end loop;
   end Message_Task;
   
   -- Create multiple tasks
   Task1 : Message_Task;
   Task2 : Message_Task;
   Task3 : Message_Task;
   Task4 : Message_Task;
   Task5 : Message_Task;

begin
   Put_Line("Starting parallel tasks...");
   
   -- Main program waits for tasks to complete
   null; -- Tasks run in parallel automatically
   
   Put_Line("All tasks completed.");
end Parallel_Message_Task;