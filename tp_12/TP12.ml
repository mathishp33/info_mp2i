
let rec fact n = if n < 2 then 1 else fact (n - 1) + fact (n - 2);;
assert ((fact 1) = 1);;
assert ((fact 2) = 2);;
assert ((fact 3) = 3);;

let renverse (a, b) = (b, a);;
assert ((renverse (3, 5)) = (5, 3));;
assert ((renverse (5, 5)) = (5, 5));;
assert ((renverse (8, 5)) = (5, 8));;

let rec repete_n s n = if n = 0 then "" else (repete_n s (n - 1)) ^ s;;
assert ((repete_n "hello " 2) = "hello hello ");;

let factit n = let tab = Array.make n 1 in begin
    for i = 2 to Array.length tab - 1 do
        tab.(i) <- tab.(i - 1) + tab.(i - 2);
    done;
    tab.(Array.length tab - 1)
end;;
assert ((fact 1) = 1);;
assert ((fact 2) = 2);;
assert ((fact 3) = 3);;


let somme tab = let s = ref 0 in 
    for i = 0 to Array.length tab -1 do 
        s := !s + tab.(i);
    done;
!s;;

let contient tab elem = let egal = ref false in 
    for i = 0 to Array.length tab - 1 do
        if tab.(i) == elem then egal := true;
    done;
!egal;;

