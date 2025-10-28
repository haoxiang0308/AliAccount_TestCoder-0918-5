(* Recursive factorial function in OCaml *)
let rec factorial n =
  if n <= 1 then
    1
  else
    n * factorial (n - 1)

(* Example usage *)
let () =
  print_int (factorial 5);  (* This will print 120 *)
  print_newline ();
  print_int (factorial 0);  (* This will print 1 *)
  print_newline ();
  print_int (factorial 10) (* This will print 3628800 *)