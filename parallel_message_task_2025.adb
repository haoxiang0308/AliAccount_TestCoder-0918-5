with Ada.Text_IO;
with Ada.Integer_Text_IO;
with Ada.Task_Identification;

procedure parallel_message_task_2025 is

   task type Printer_Task;
   
   task body Printer_Task is
      Task_Id : Ada.Task_Identification.Task_Id;
      Counter : Integer := 1;
   begin
      Task_Id := Ada.Task_Identification.Current_Task;
      for I in 1..5 loop
         Ada.Text_IO.Put_Line("Task " & 
           Ada.Task_Identification.Image(Task_Id) & 
           " printing message " & Integer'Image(I));
         delay 0.5; -- 等待0.5秒再打印下一条消息
         Counter := Counter + 1;
      end loop;
   end Printer_Task;

   -- 创建多个任务实例
   Task1 : Printer_Task;
   Task2 : Printer_Task;
   Task3 : Printer_Task;

begin
   Ada.Text_IO.Put_Line("Starting parallel tasks...");
   
   -- 等待所有任务完成
   null; -- 任务在程序结束时会自动等待完成
   
   Ada.Text_IO.Put_Line("All tasks completed.");
end parallel_message_task_2025;