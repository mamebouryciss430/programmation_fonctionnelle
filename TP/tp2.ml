
let aleatoire = Random.self_init () (* ou let () = Random.self_init ()*)

let lancer_de () = Random.int 7

let jouer () = 
  let rec aux s =
    if lancer_de () < 5 then begin 
      print_int s;
      print_int (lancer_de ());
      (lancer_de (),s);
    end
    else begin

      aux (s+1)
    end
  in aux 0



let tour_501 sr = 
  let t = lancer_de ()+lancer_de ()+lancer_de ()
  in 
  if t < sr then (sr-t)
  else sr

          
let rec jouer_501 nj = 
  let rec aux sr = 
   if sr < 0 then ()
   
   else begin
    print_int (tour_501 501);
    print_char ' ';
    jouer_501 (nj-1);
   end
  in aux 501