(* OCaml模块：封装常用数学函数 *)
module MathFunctions = struct

  (* 加法函数 *)
  let add x y = x + y

  (* 减法函数 *)
  let subtract x y = x - y

  (* 乘法函数 *)
  let multiply x y = x * y

  (* 除法函数 *)
  let divide x y = 
    if y = 0 then 
      failwith "Division by zero"
    else 
      x / y

  (* 幂函数 *)
  let power base exp =
    let rec pow acc n =
      if n <= 0 then acc
      else pow (acc * base) (n - 1)
    in
    pow 1 exp

  (* 绝对值函数 *)
  let abs x = if x < 0 then -x else x

  (* 最大值函数 *)
  let max x y = if x > y then x else y

  (* 最小值函数 *)
  let min x y = if x < y then x else y

  (* 阶乘函数 *)
  let factorial n =
    let rec fact acc i =
      if i <= 1 then acc
      else fact (acc * i) (i - 1)
    in
    if n < 0 then failwith "Factorial of negative number"
    else fact 1 n

  (* 求平方根的近似值函数 (牛顿法) *)
  let sqrt x =
    let rec sqrt_iter guess =
      let new_guess = (guess +. x /. guess) /. 2.0 in
      if abs_float (new_guess *. new_guess -. x) < 0.0001 then new_guess
      else sqrt_iter new_guess
    in
    if x < 0.0 then failwith "Square root of negative number"
    else if x = 0.0 then 0.0
    else sqrt_iter 1.0

  (* 求最大公约数函数 *)
  let gcd a b =
    let rec gcd_iter x y =
      if y = 0 then x
      else gcd_iter y (x mod y)
    in
    gcd_iter (abs a) (abs b)

end

(* 使用示例 *)
let () =
  print_endline "MathFunctions 模块示例：";
  print_int (MathFunctions.add 5 3); print_newline ();  (* 输出 8 *)
  print_int (MathFunctions.subtract 10 4); print_newline ();  (* 输出 6 *)
  print_int (MathFunctions.multiply 6 7); print_newline ();  (* 输出 42 *)
  print_int (MathFunctions.power 2 8); print_newline ();  (* 输出 256 *)
  print_int (MathFunctions.factorial 5); print_newline ();  (* 输出 120 *)
  print_int (MathFunctions.gcd 48 18); print_newline ();  (* 输出 6 *)