(* let rec print_list = fun (lst : int list) : unit -> *)
(*  match lst with *)
(*  | [] -> print_newline () *)
(*  | [x] -> print_int x; print_newline () *)
(*  | x :: reste -> print_int x; print_string ""; print_list reste *)


let encode = fun (lst: 'a list): (int * 'a) list ->
    let rec aux = fun (lst: 'a list) (acc: (int * 'a) list) (count:int): (int * 'a) list ->
        match lst with
        | [] -> acc
        | [h] -> (count, h) :: acc
        | h1 :: (h2 :: _ as t) ->
            if h1 = h2 then
                aux t acc (count + 1)
            else
                aux t ((count, h1) :: acc) 1
    in
    let rec reverse = fun (lst: (int * 'a) list): (int * 'a) list ->
        match lst with
        | [] -> []
        | h :: t -> reverse t @ [h]
    in reverse (aux lst [] 1 )

let rebuildList = fun (lst: (int * 'a) list): 'a list ->
    let rec aux = fun (lst: (int * 'a) list) (acc: 'a list): 'a list ->
        match lst with
        | [] -> acc
        | [h] -> let (count, value) = h in
                 aux [] (acc @ [count; value])
        | h1 :: t ->
            let (count, value) = h1 in
            aux t (acc @ [count; value])
    in aux lst []

let digit_to_string = fun (d : int) : string ->
  match d with
  | 1 -> "1"
  | 2 -> "2"
  | 3 -> "3"
  | 4 -> "4"
  | 5 -> "5"
  | 6 -> "6"
  | 7 -> "7"
  | 8 -> "8"
  | 9 -> "9"
  | _ -> "0"

let list_to_string = fun (lst : int list) : string ->
  let rec aux = fun (lst : int list) (acc : string) : string ->
    match lst with
    | [] -> acc
    | h :: t -> aux t (acc ^ digit_to_string h)
  in
  aux lst ""

let sequence = fun (n: int): string ->
    if n <= 0 then ""
    else begin
    	let rec seq = fun (lst: int list) (counter: int): string ->
    	    if counter <= 1 then list_to_string lst
    	    else begin
(*    	        print_list (lst); *)
                seq (rebuildList (encode lst)) (counter - 1);
    	    end
    	in seq [1] n
    end


let () =
    sequence 1 |> print_string; print_char('\n');
    sequence 2 |> print_string; print_char('\n');
    sequence 7 |> print_string; print_char('\n');
    sequence 10 |> print_string; print_char('\n');
