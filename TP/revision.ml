open String
let epelle chaine = 
  let rec aux i = if i < String.length chaine then begin
     print_char chaine.[i];
     print_char ' '
     aux (i+1)
  end else ()
in aux 0

let rec meme_longueur liste1 liste2 = match (liste1,liste2) with
   |([],[]) -> true
   |(_,[]) -> false
   |([],_) -> false
   |(x::xs,y::ys) -> meme_longueur xs ys

let rec verifie liste = match liste with
   |[] -> true
   |(x,y)::[] -> true
   |(x,y)::(z,t)::q -> if z<(x+y) then false else verifie ((z,t)::q)

let rec libere adr taille liste = match liste with
   |[] -> (adr,taille)::[] (* Si la liste est vide on renvoie une liste contenant l'element*)
   |(x,y)::q -> let n=adr+taille in
                if adr<x && n<x then (adr,taille)::(x,y)::q (* Si l'adresse de 
                l'element est avant l'adresse du premier element de la liste sans qu'elle empiete l'adresse suivante*)
                else if adr<x && n>x then failwith "erreur"(* Si on trouve sa bonne place
                  mais son ajout empiete l'adresse suivante*)
                else
                   (x,y)::(libere adr taille q) (* dans les autres cas garder le premier element de la liste 
                   et faire un appel recursif sur le reste de la liste*)

open List                   
type pos = {x:int;y:int}
type direction = Nord| Sud | Est | Ouest
type instruction = {dir:direction; saut:int}
type programme = instruction list

let exec_ins p ins = match ins with
   |{dir=Nord; saut=n} -> {x=p.x;y=p.y+n}
   |{dir=Est; saut=n} -> {x=p.x-n;y=p.y}
   |{dir=Ouest; saut=n} -> {x=p.x+n;y=p.y}
   |{dir=Sud; saut=n} -> {x=p.x;y=p.y-n}

let test_ins1 = exec_ins {x=0;y=0} {dir=Nord; saut=10}
let test_ins2 = exec_ins {x=0;y=10} {dir=Est; saut=5}

let rec exec_prog p prog = match prog with
   |[] -> p
   |ins::q -> exec_prog (exec_ins p ins) q

let exec_prog2 p prog = List.fold_left exec_ins p prog

let test_prog1 = exec_prog {x=0;y=0} [{dir=Nord; saut=10};{dir=Est; saut=5}]
let test_prog2 = exec_prog2 {x=0;y=0} [{dir=Nord; saut=10};{dir=Est; saut=5}]

let rec check_vitesse prog = match prog with
   |[] -> true
   |{dir=d; saut=n}::q -> if n>10 then false else check_vitesse q

let check_vitesse2 prog = List.fold_left (fun v ins-> ins.saut<=10 && v) true prog

let test_vitesse1 = check_vitesse [{dir=Nord; saut=10};{dir=Est; saut=5}]
let test_vitesse2 = check_vitesse2 [{dir=Nord; saut=10};{dir=Est; saut=5}]

let rec nettoie prog = match prog with
   |[] -> []
   |{dir=d; saut=p}::q -> if p<=10 then {dir=d; saut=p}::(nettoie q) else nettoie q

let nettoie2 prog = 
   let supp ins v = if ins.saut<=10 then ins::v else v in
   List.fold_right supp prog []


let test_nettoie1 = nettoie [{dir=Nord; saut=10};{dir=Est; saut=5};{dir=Ouest; saut=15}]
let test_nettoie2 = nettoie2 [{dir=Nord; saut=10};{dir=Est; saut=5};{dir=Ouest; saut=15}]

(*route: pos->pos->programme*)
(*let route p1 p2 = 
   let rec aux p1 p2 prog = match p1 with
      |{x=x1;y=y1} -> if x1=p2.x && y1=p2.y then prog else begin
         let dx = p2.x-x1 in
         let dy = p2.y-y1 in
         let d = abs dx - abs dy in
         if dx>0 then aux {x=x1+1;y=y1} p2 ({dir=Est; saut=1}::prog)*)

(*div_option: float->float->float option*)
let div_option x y = if y=0.0 then None else Some (x/.y)
let test_div_option1 = div_option 10.0 0.0
let test_div_option2 = div_option 10.0 2.0

 (*filter_option: ('a option) list -> 'a list*)  
let rec filter_option l = match l with
   |[] -> []
   |Some x::q -> x::(filter_option q)
   |None::q -> filter_option q

let test_filter_option = filter_option [Some 1;None;Some 2;None;Some 3]

(*map_filter: ('a->'b option) -> 'a list -> 'b list*)
