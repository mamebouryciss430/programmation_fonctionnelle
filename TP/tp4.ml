type face = V2|V3|V4|V5|V6|V7|V8|V9|V10|VALET|DAME|ROI|AS
type couleur = PIQUES | COEUR| CARREAU | TREFLE
type carte = { face:face; couleur:couleur }
let roipique = { face=ROI; couleur=PIQUES }
let ascoeur =  { face=AS; couleur=COEUR }


let ordre face = match face with
                |V2 -> 1
                |V3 -> 2
                |V4 -> 3
                |V5 -> 4
                |V6 -> 5
                |V7 -> 6
                |V8 -> 7
                |V9 -> 8
                |V10 -> 9
                |VALET -> 10
                |DAME -> 11
                |ROI -> 12
                |AS -> 13
                

let compare carte1 carte2 = if ordre (carte1.face) < ordre (carte1.face) then carte1
                            else carte2

let rec pop f i = match f with
  | [] -> failwith "Queue is empty"
  | (t::q) -> if i = 0 then (t,q) else let (elm,tmp) = pop q (i-1) in (elm,t::tmp)


let rec melange l = match l with
  | [] -> []
  | t::q ->  let (elm,tmp) = pop q (Random.int (List.length q)) in elm::(melange tmp)

let rec combine_one l elem = match l with
  | [] -> []
  | t::q -> (t,elem)::(combine_one q elem)

let rec combine l1 l2 = match l2 with
  | [] -> []
  | t::q -> (combine_one l1 t) @ combine l1 q

let deck = combine ["V2";"V3";"V4";"V5";"V6";"V7";"V8";"V9";"V10";"VALET";"DAME";"ROI";"AS"] ["PIQUES" ; "COEUR"; "CARREAU" ; "TREFLE"]

let distribue () = melange deck