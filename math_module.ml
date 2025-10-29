(* OCaml模块：封装常用数学函数 *)
module Math = struct
  (* 计算平方 *)
  let square x = x *. x

  (* 计算立方 *)
  let cube x = x *. x *. x

  (* 计算绝对值 *)
  let abs x = if x >= 0.0 then x else ~-.x

  (* 计算两数的最大值 *)
  let max x y = if x >= y then x else y

  (* 计算两数的最小值 *)
  let min x y = if x <= y then x else y

  (* 计算阶乘 - 整数版本 *)
  let factorial n =
    if n < 0 then invalid_arg "factorial: input must be non-negative"
    else
      let rec aux acc i =
        if i <= 1 then acc
        else aux (acc * i) (i - 1)
      in
      aux 1 n

  (* 计算幂次方 *)
  let power base exp = base ** exp

  (* 计算平方根 *)
  let sqrt x = if x < 0.0 then invalid_arg "sqrt: input must be non-negative" else sqrt x

  (* 计算自然对数 *)
  let ln x = if x <= 0.0 then invalid_arg "ln: input must be positive" else log x

  (* 计算以10为底的对数 *)
  let log10 x = if x <= 0.0 then invalid_arg "log10: input must be positive" else log10 x

  (* 计算圆的面积 *)
  let circle_area r = if r < 0.0 then invalid_arg "circle_area: radius must be non-negative" else 3.141592653589793238 *. (r *. r)

  (* 计算圆的周长 *)
  let circle_circumference r = if r < 0.0 then invalid_arg "circle_circumference: radius must be non-negative" else 2.0 *. 3.141592653589793238 *. r

  (* 生成随机数 (0到1之间) *)
  let random () = Random.float 1.0

  (* 生成指定范围内的随机数 *)
  let random_range min max = 
    if min > max then invalid_arg "random_range: min cannot be greater than max"
    else min +. (Random.float (max -. min))
end