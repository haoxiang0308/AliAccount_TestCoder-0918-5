(* OCaml模块：封装数学函数 *)
module MathFunctions = struct
  (* 计算平方 *)
  let square x = x *. x

  (* 计算立方 *)
  let cube x = x *. x *. x

  (* 计算绝对值 *)
  let abs x = if x >= 0.0 then x else ~-.x

  (* 计算两数之和 *)
  let add x y = x +. y

  (* 计算两数之差 *)
  let sub x y = x -. y

  (* 计算两数之积 *)
  let mul x y = x *. y

  (* 计算两数之商 *)
  let div x y = 
    if y = 0.0 then failwith "Division by zero"
    else x /. y

  (* 计算幂次方 *)
  let power base exp = base ** exp

  (* 计算平方根 *)
  let sqrt x = 
    if x < 0.0 then failwith "Square root of negative number"
    else sqrt x

  (* 计算自然对数 *)
  let ln x = 
    if x <= 0.0 then failwith "Logarithm of non-positive number"
    else log x

  (* 计算以10为底的对数 *)
  let log10 x = 
    if x <= 0.0 then failwith "Logarithm of non-positive number"
    else log10 x

  (* 计算正弦值 *)
  let sin x = sin x

  (* 计算余弦值 *)
  let cos x = cos x

  (* 计算正切值 *)
  let tan x = tan x

  (* 计算最大值 *)
  let max x y = if x >= y then x else y

  (* 计算最小值 *)
  let min x y = if x <= y then x else y

  (* 计算阶乘 *)
  let factorial n =
    if n < 0 then failwith "Factorial of negative number"
    else
      let rec fact acc i =
        if i <= 1 then acc
        else fact (acc * i) (i - 1)
      in
      fact 1 n

  (* 计算两个整数的最大公约数 *)
  let gcd a b =
    let rec gcd' a b =
      if b = 0 then a
      else gcd' b (a mod b)
    in
    gcd' (abs a) (abs b)

  (* 计算圆的面积 *)
  let circle_area radius = 3.141592653589793238 *. (square radius)

  (* 计算圆的周长 *)
  let circle_circumference radius = 2.0 *. 3.141592653589793238 *. radius
end

(* 使用示例 *)
let () =
  print_endline "MathFunctions 模块示例：";
  Printf.printf "2的平方: %f\n" (MathFunctions.square 2.0);
  Printf.printf "3的立方: %f\n" (MathFunctions.cube 3.0);
  Printf.printf "5和3的最大值: %f\n" (MathFunctions.max 5.0 3.0);
  Printf.printf "阶乘5: %d\n" (MathFunctions.factorial 5);
  Printf.printf "圆半径为2的面积: %f\n" (MathFunctions.circle_area 2.0)