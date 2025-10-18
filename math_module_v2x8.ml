(* OCaml模块：封装常用数学函数 *)
module MathFunctions = struct
  (* 基本运算函数 *)
  let add x y = x +. y
  let subtract x y = x -. y
  let multiply x y = x *. y
  let divide x y = 
    if y = 0.0 then 
      failwith "Division by zero"
    else 
      x /. y
  
  (* 幂运算 *)
  let power base exponent = base ** exponent
  
  (* 平方和平方根 *)
  let square x = x *. x
  let sqrt x = 
    if x < 0.0 then 
      failwith "Square root of negative number"
    else 
      Stdlib.sqrt x
  
  (* 三角函数 *)
  let sin x = Stdlib.sin x
  let cos x = Stdlib.cos x
  let tan x = Stdlib.tan x
  let asin x = Stdlib.asin x
  let acos x = Stdlib.acos x
  let atan x = Stdlib.atan x
  let atan2 y x = Stdlib.atan2 y x
  
  (* 指数和对数函数 *)
  let exp x = Stdlib.exp x
  let log x = Stdlib.log x  (* 自然对数 *)
  let log10 x = Stdlib.log10 x  (* 以10为底的对数 *)
  
  (* 绝对值 *)
  let abs x = Stdlib.abs_float x
  
  (* 取整函数 *)
  let floor x = Stdlib.floor x
  let ceil x = Stdlib.ceil x
  let round x = 
    if x >= 0.0 then 
      floor (x +. 0.5) 
    else 
      ceil (x -. 0.5)
  
  (* 最大值和最小值 *)
  let max x y = if x > y then x else y
  let min x y = if x < y then x else y
  
  (* 常数定义 *)
  let pi = Stdlib.pi
  let e = exp 1.0
  
  (* 阶乘函数 *)
  let factorial n =
    if n < 0 then 
      failwith "Factorial of negative number"
    else
      let rec fact acc i =
        if i <= 1 then acc
        else fact (acc * i) (i - 1)
      in
      fact 1 n
  
  (* 排列和组合 *)
  let permutation n r =
    if n < r || n < 0 || r < 0 then
      failwith "Invalid parameters for permutation"
    else
      let n_fact = factorial n in
      let n_r_fact = factorial (n - r) in
      n_fact / n_r_fact
  
  let combination n r =
    if n < r || n < 0 || r < 0 then
      failwith "Invalid parameters for combination"
    else
      let n_fact = factorial n in
      let r_fact = factorial r in
      let n_r_fact = factorial (n - r) in
      n_fact / (r_fact * n_r_fact)
  
  (* 距离计算 *)
  let distance_2d x1 y1 x2 y2 = 
    sqrt (((x2 -. x1) ** 2.0) +. ((y2 -. y1) ** 2.0))
  
  (* 角度转换 *)
  let to_radians degrees = degrees *. pi /. 180.0
  let to_degrees radians = radians *. 180.0 /. pi
end

(* 使用示例 *)
let () =
  Printf.printf "Pi = %f\n" MathFunctions.pi;
  Printf.printf "E = %f\n" MathFunctions.e;
  Printf.printf "Sin(PI/2) = %f\n" (MathFunctions.sin (MathFunctions.pi /. 2.0));
  Printf.printf "2^3 = %f\n" (MathFunctions.power 2.0 3.0);
  Printf.printf "Square root of 9 = %f\n" (MathFunctions.sqrt 9.0);
  Printf.printf "Factorial of 5 = %d\n" (MathFunctions.factorial 5);
  Printf.printf "Distance between (0,0) and (3,4) = %f\n" (MathFunctions.distance_2d 0.0 0.0 3.0 4.0)