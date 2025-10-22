with Ada.Text_IO; use Ada.Text_IO;
with Ada.Integer_Text_IO;
with Ada.Float_Text_IO;
with Ada.Calendar;
with Ada.Calendar.Formatting;
with Ada.Delay;

procedure parallel_message_task_98765 is

   task type Message_Task (ID : Integer);
   task type Counter_Task (ID : Integer);

   task body Message_Task is
   begin
      for i in 1..3 loop
         Put_Line("Message Task #" & Integer'Image(ID) & " - Message " & Integer'Image(i));
         delay 0.3;
      end loop;
      Put_Line("Message Task #" & Integer'Image(ID) & " completed.");
   end Message_Task;

   task body Counter_Task is
      Counter : Integer := 0;
   begin
      for i in 1..10 loop
         Counter := Counter + 1;
         Put_Line("Counter Task #" & Integer'Image(ID) & " - Count: " & Integer'Image(Counter));
         delay 0.2;
      end loop;
      Put_Line("Counter Task #" & Integer'Image(ID) & " finished counting.");
   end Counter_Task;

   M1 : Message_Task (ID => 1);
   M2 : Message_Task (ID => 2);
   C1 : Counter_Task (ID => 1);
   C2 : Counter_Task (ID => 2);

begin
   Put_Line("Parallel Tasks Program Started");
   delay 2.0; -- Allow tasks to run
   Put_Line("All tasks should be running now.");
end parallel_message_task_98765;