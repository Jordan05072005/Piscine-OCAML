let rec contains = fun (x : 'a) (lst : 'a list) : bool ->
  match lst with
  | [] -> false
  | h :: t -> h = x || contains x t

let crossover = fun (l1 : 'a list) (l2 : 'a list) : 'a list ->
    let rec f = fun (l1 : 'a list) (l2 : 'a list) (acc: 'a list) ->
        match l1 with
        | [] -> acc
        | h :: t ->
          if contains h l2 then h :: f t l2 acc
          else f t l2 acc
    in f l1 l2 []

(* ===== Tests ===== *)

let () =
  let rec print_ints = fun (lst : int list) : unit ->
    match lst with
    | [] -> print_endline "]"
    | [x] -> print_int x; print_endline "]"
    | x :: t -> print_int x; print_string "; "; print_ints t
  in
  let rec print_chars = fun (lst : char list) : unit ->
    match lst with
    | [] -> print_endline "]"
    | [x] -> print_char x; print_endline "]"
    | x :: t -> print_char x; print_string "; "; print_chars t
  in
  let rec print_strings = fun (lst : string list) : unit ->
    match lst with
    | [] -> print_endline "]"
    | [x] -> print_string x; print_endline "]"
    | x :: t -> print_string x; print_string "; "; print_strings t
  in
  print_string "crossover [1; 2; 3; 4] [3; 4; 5]      = [";
  print_ints (crossover [1; 2; 3; 4] [3; 4; 5]);
  print_string "crossover [1; 2; 3] [4; 5; 6]         = [";
  print_ints (crossover [1; 2; 3] [4; 5; 6]);
  print_string "crossover [5; 1; 4] [1; 5; 4]         = [";
  print_ints (crossover [5; 1; 4] [1; 5; 4]);
  print_string "crossover [] [1; 2; 3]                = [";
  print_ints (crossover [] [1; 2; 3]);
  print_string "crossover [1; 2; 3] []                = [";
  print_ints (crossover [1; 2; 3] []);
  print_string "crossover ['a'; 'b'; 'c'] ['c'; 'a']  = [";
  print_chars (crossover ['a'; 'b'; 'c'] ['c'; 'a']);
  print_string "crossover [\"oui\"; \"non\"] [\"non\"]      = [";
  print_strings (crossover ["oui"; "non"] ["non"])