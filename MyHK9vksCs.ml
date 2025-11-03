(* Função recursiva de cauda para calcular o fatorial de um número *)
let rec factorial_tail_recursive n acc = 
  if n <= 1 then 
    acc 
  else 
    factorial_tail_recursive (n - 1) (n * acc);;

(* Função auxiliar para inicializar o acumulador *)
let factorial n = 
  factorial_tail_recursive n 1;;

(* Exemplo de uso *)
let result = factorial 5;;
