let fonction (x,y) liste = match liste with
   |0::q -> x +1
   |_ -> y+1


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


let aleatoire = Random.self_init ()
let tire_carte = match  (Random.int 13) with 
                |0 -> V2
                |1 -> V3
                |2 -> V4
                |3 -> V5
                |4 -> V6
                |5 -> V7
                |6 -> V8
                |7 -> V9
                |8 -> V10
                |9 -> VALET
                |10 -> DAME
                |11 -> ROI
                |12 -> AS
                |_ -> failwith "invalide"

let tire_couleur =  match  (Random.int 4) with 
                 |0 -> PIQUES
                 |1 -> COEUR 
                 |2 -> CARREAU
                 |3 -> TREFLE
                 |_ -> failwith "invalid"

let tire_random = { face= tire_carte; couleur=tire_couleur}

let affiche_couleur couleur = match  couleur with
                 |PIQUES -> "PIQUES"
                 |COEUR -> "COEUR"
                 |CARREAU -> "CARREAU"
                 |TREFLE -> "TREFLE"
                 |_ -> failwith "inconnu"

let affiche_face face = match face with 
                        |V2 -> "2"
                        |V3 -> "3"
                        |V4 -> "4"
                        |V5 -> "5"
                        |V6 -> "6"
                        |V7 -> "7"
                        |V8 -> "8"
                        |V9 -> "9"
                        |V10 -> "10"
                        |VALET -> "VALET"
                        |DAME -> "DAME"
                        |ROI -> "ROI"
                        |AS -> "AS"  
                        |_ -> failwith "inconnu"

let affiche_carte carte = affiche_face carte.face ^ " " ^ affiche_couleur carte.couleur

let test ()= 
   let rec aux tirage = if tirage < 100 then begin
                          affiche_carte tire_random; 
                          aux (tirage+1)
                        end
   in aux 0

