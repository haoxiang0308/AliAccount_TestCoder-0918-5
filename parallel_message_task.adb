with Ada.Text_IO;
with Ada.Task_Identification;

procedure Parallel_Message_Task is

   task type Message_Task;
   
   task body Message_Task is
      Task_Id : Ada.Task_Identification.Task_Id;
   begin
      Task_Id := Ada.Task_Identification.Current_Task;
      for I in 1..5 loop
         Ada.Text_IO.Put_Line("Task " & 
            Ada.Task_Identification.Image(Task_Id) & 
            " - Message " & Integer'Image(I));
         delay 0.1;  -- 短暂延迟以展示并行性
      end loop;
   end Message_Task;

   -- 创建多个任务实例
   Task1 : Message_Task;
   Task2 : Message_Task;
   Task3 : Message_Task;

begin
   Ada.Text_IO.Put_Line("Starting parallel message tasks...");
   
   -- 等待所有任务完成
   null; -- 实际上任务会在程序结束前完成
   
   Ada.Text_IO.Put_Line("All tasks completed.");
end Parallel_Message_Task;