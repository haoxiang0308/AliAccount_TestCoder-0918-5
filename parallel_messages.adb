with Ada.Text_IO;
with Ada.Integer_Text_IO;
with Ada.Numerics.Discrete_Random;

procedure Parallel_Messages is
   package TIO renames Ada.Text_IO;
   
   -- 定义一个任务类型用于并行打印
   task type Message_Task is
      entry Start(Msg: String);
   end Message_Task;
   
   -- 实现任务
   task body Message_Task is
      My_Message : String(1..100);
      Msg_Length : Natural;
   begin
      accept Start(Msg: String) do
         My_Message(1..Msg'Length) := Msg;
         Msg_Length := Msg'Length;
      end Start;
      
      for I in 1..5 loop
         TIO.Put_Line("Task " & Integer'Image(Msg_Length) & " says: " & My_Message(1..Msg_Length) & " (iteration" & Integer'Image(I) & ")");
         delay 0.1; -- 稍作延迟以观察并行效果
      end loop;
   end Message_Task;
   
   -- 创建多个任务实例
   Task1 : Message_Task;
   Task2 : Message_Task;
   Task3 : Message_Task;
   
begin
   TIO.Put_Line("Starting parallel tasks...");
   
   -- 启动任务
   Task1.Start("Hello from Task 1!");
   Task2.Start("Greetings from Task 2!");
   Task3.Start("Message from Task 3!");
   
   TIO.Put_Line("All tasks started. Waiting for completion...");
   
   -- 程序等待所有任务完成
   null; -- 实际上任务会在完成其循环后自动结束
end Parallel_Messages;