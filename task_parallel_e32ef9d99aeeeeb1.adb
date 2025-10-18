with Ada.Text_IO;
with Ada.Task_Identification;
with Ada.Real_Time;
use Ada.Real_Time;

procedure Task_Parallel_e32ef9d99aeeeeb1 is
   package TIO renames Ada.Text_IO;
   
   -- 定义任务类型
   task type Message_Task(Id : Natural);
   
   -- 任务对象数组
   type Task_Array is array (1..5) of Message_Task;
   Tasks : Task_Array;
   
   -- 任务类型定义
   task body Message_Task is
      Task_Id : Ada.Task_Identification.Task_Id;
      Delay_Time : Time;
   begin
      Task_Id := Ada.Task_Identification.Current_Task;
      -- 生成一个随机延迟时间，以使任务输出更随机
      Delay_Time := Clock + Milliseconds(Integer(Id) * 100 + 500);
      
      delay until Delay_Time;
      
      -- 打印消息
      TIO.Put_Line("Parallel Task #" & 
         Natural'Image(Id) & 
         " running, task ID: " & 
         Ada.Task_Identification.Image(Task_Id)(1..20));
         
      -- 再次延迟后打印结束消息
      Delay_Time := Clock + Milliseconds(200);
      delay until Delay_Time;
      TIO.Put_Line("Parallel Task #" & Natural'Image(Id) & " completed.");
   end Message_Task;

begin
   TIO.Put_Line("Starting parallel tasks with random delays...");
   
   -- 等待所有任务完成（通过延迟确保它们有时间完成）
   delay until Clock + Milliseconds(2000);
   
   TIO.Put_Line("All tasks completed.");
end Task_Parallel_e32ef9d99aeeeeb1;