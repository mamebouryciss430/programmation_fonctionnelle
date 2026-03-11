(*une expression arithmétique sur les entiers avec au moins 3 opérateurs,*)
3+4-5*2

(*une expression booléenne avec au moins 3 opérateurs et deux déclarations,*)
let x=2
let y=3
let exp = (x=5)&&(x<3)

(*une expression contenant au top level un if,*)
let exp1 = if exp then x else y

(*— une fonction qui prend en argument une fonction,*)
let g a = a or true
let f h = h false

(*— une fonction récursive simple de votre choix,*)

let rec fib n = if n=0 or n=1 then 1
                else fib (n-1) + fib(n-2)

(*— une expression provoquant les erreurs de typage suivantes (remarquez que OCaml identifie précisément la sous-expression mal typée) :*)
(* Error: This expression has type float but an expression was
expected of type int*)
let simple n = if n=3 then 5.0 else n+1 

(*— Error: This function has type int -> int It is applied to
too many arguments; maybe you forgot a ‘;’.*)
let pred n = if n=0 then 0 else n-1
pred 2 3

(*— Error: This expression has type int This is not a function;
it cannot be applied.*)
let z = 4
z 1


(*Exercice 2*)

(*Type*)
ackermann:: int->int->int
let rec ackermann m n = if m=0 then n+1
                        else if (n=0) & (m>0) then ackermann (m-1) 1
                        else (ackermann (m-1) (ackermann m (n-1)))

pretty_ackermann 