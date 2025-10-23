with Ada.Text_IO;
with Ada.Integer_Text_IO;
with Ada.Task_Identification;

procedure parallel_task_example is
   task type printer_task;
   task array_of_tasks : array (1..3) of printer_task;
   
   task body printer_task is
      task_id : Ada.Task_Identification.Task_Id;
      counter : Integer := 1;
   begin
      task_id := Ada.Task_Identification.Current_Task;
      for i in 1..5 loop
         Ada.Text_IO.Put_Line("Task " & 
            Ada.Task_Identification.Image(task_id) & 
            " printing message " & Integer'Image(i));
         delay 0.1; -- 稍微延迟以显示并行效果
         counter := counter + 1;
      end loop;
   end printer_task;
   
begin
   Ada.Text_IO.Put_Line("Main program started");
   -- 等待所有任务完成
   for t of array_of_tasks loop
      null; -- 任务自动运行
   end loop;
   Ada.Text_IO.Put_Line("Main program finished");
end parallel_task_example;
