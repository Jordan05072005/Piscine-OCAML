let encode = fun (lst: 'a list): (int * 'a) list ->
    let rec aux = fun (lst: 'a list) (acc: (int * 'a) list) (count:int): (int * 'a) list ->
        match lst with
        | [] -> acc
        | [h] -> (count, h) :: acc
        | h1 :: (h2 :: _ as t) ->
            if h1 = h2 then
                aux t ((count + 1, h1) :: acc) (count + 1)
            else
                aux t ((count, h1) :: acc) 1
    in
    let rec reverse = fun (lst: (int * 'a) list): (int * 'a) list ->
        match lst with
        | [] -> []
        | h :: t -> reverse t @ [h]
    in reverse (aux lst [] 1)

let () =
    let lst = ['a'; 'a'; 'b'; 'c'; 'c'; 'c'; 'd'] in
    let encoded_lst = encode lst in
    List.iter (fun (count, value) -> Printf.printf "(%d, %c) " count value) encoded_lst;
    print_newline ()