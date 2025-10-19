(* OCaml module encapsulating mathematical functions *)
module MathFunctions = struct
  (* Basic arithmetic operations *)
  let add x y = x +. y
  let subtract x y = x -. y
  let multiply x y = x *. y
  let divide x y = 
    if y = 0.0 then 
      failwith "Division by zero"
    else 
      x /. y

  (* Power and root functions *)
  let power base exponent = base ** exponent
  let square x = x *. x
  let cube x = x *. x *. x
  let sqrt x = 
    if x < 0.0 then 
      failwith "Square root of negative number"
    else 
      sqrt x

  (* Trigonometric functions *)
  let sin x = sin x
  let cos x = cos x
  let tan x = tan x
  let asin x = asin x
  let acos x = acos x
  let atan x = atan x

  (* Logarithmic functions *)
  let ln x = log x
  let log10 x = log10 x
  let log_base base x = (log x) /. (log base)

  (* Absolute value and sign *)
  let abs x = if x >= 0.0 then x else -. x
  let sign x = 
    if x > 0.0 then 1.0
    else if x < 0.0 then -1.0
    else 0.0

  (* Constants *)
  let pi = 3.14159265358979323846
  let e = 2.71828182845904523536
end

(* Example usage functions *)
let example_usage () = 
  let open MathFunctions in
  Printf.printf "2 + 3 = %f\n" (add 2.0 3.0);
  Printf.printf "5 - 2 = %f\n" (subtract 5.0 2.0);
  Printf.printf "4 * 3 = %f\n" (multiply 4.0 3.0);
  Printf.printf "10 / 2 = %f\n" (divide 10.0 2.0);
  Printf.printf "2^3 = %f\n" (power 2.0 3.0);
  Printf.printf "sqrt(16) = %f\n" (sqrt 16.0);
  Printf.printf "sin(pi/2) = %f\n" (sin (pi /. 2.0));
  Printf.printf "ln(e) = %f\n" (ln e)