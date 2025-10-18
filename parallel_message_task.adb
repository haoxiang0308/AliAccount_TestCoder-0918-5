with Ada.Text_IO;
with Ada.Task_Identification;
with Ada.Numerics.Discrete_Random;

procedure Parallel_Message_Task is
   package TIO renames Ada.Text_IO;
   
   -- 定义任务类型
   task type Message_Task;
   
   -- 任务对象数组
   type Task_Array is array (1..5) of Message_Task;
   Tasks : Task_Array;
   
   -- 随机数生成器
   subtype Message_Range is Integer range 1..100;
   package Random_Msg is new Ada.Numerics.Discrete_Random(Message_Range);
   use Random_Msg;
   Gen : Generator;
   
   -- 任务类型定义
   task body Message_Task is
      Task_Id : Ada.Task_Identification.Task_Id;
      Rand_Msg : Message_Range;
   begin
      Task_Id := Ada.Task_Identification.Current_Task;
      Reset(Gen); -- 重置随机数生成器
      Rand_Msg := Random(Gen);
      
      -- 打印消息
      TIO.Put_Line("Task " & 
         Ada.Task_Identification.Image(Task_Id)(1..20) & 
         " printing message: Hello from parallel task #" & 
         Integer'Image(Rand_Msg));
   end Message_Task;

begin
   TIO.Put_Line("Starting parallel tasks...");
   
   -- 等待所有任务完成
   for I in Tasks'Range loop
      null; -- 任务自动启动，这里只是等待它们完成
   end loop;
   
   TIO.Put_Line("All tasks completed.");
end Parallel_Message_Task;