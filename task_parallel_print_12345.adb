with Ada.Text_IO; use Ada.Text_IO;
with Ada.Integer_Text_IO;
with Ada.Float_Text_IO;
with Ada.Calendar;
with Ada.Calendar.Formatting;
with Ada.Delay;

procedure task_parallel_print_12345 is

   task type Print_Task;
   task type Print_Task_Delayed;

   task body Print_Task is
   begin
      for i in 1..5 loop
         Put_Line("Task " & Integer'Image(Integer(Print_Task'Identity)) & " - Message" & Integer'Image(i));
         delay 0.1;
      end loop;
   end Print_Task;

   task body Print_Task_Delayed is
      Start_Time : Ada.Calendar.Time := Ada.Calendar.Clock;
   begin
      for i in 1..5 loop
         Put_Line("Delayed Task " & Integer'Image(Integer(Print_Task_Delayed'Identity)) & 
                  " - Message" & Integer'Image(i) & 
                  " - Time elapsed: " & Duration'Image(Ada.Calendar.Clock - Start_Time) & "s");
         delay 0.2;
      end loop;
   end Print_Task_Delayed;

   T1 : Print_Task;
   T2 : Print_Task;
   T3 : Print_Task_Delayed;
   T4 : Print_Task_Delayed;

begin
   Put_Line("Main program started");
   
   -- Wait for all tasks to complete
   -- In Ada, the main procedure waits for all tasks to complete automatically
   
   Put_Line("Main program ending");
end task_parallel_print_12345;