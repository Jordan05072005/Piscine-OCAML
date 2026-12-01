let rec converges = fun (f: 'a -> 'a) (x: 'a) (n: int): bool ->
    if n < 0 then false
    else if n = 0 then x = f x
    else (converges f (f x) (n - 1)) ||  x == (f x)

let () =
     converges (( * ) 2) 2 5 |> string_of_bool |> print_endline;
     converges (fun x -> x / 2) 2 3 |> string_of_bool |> print_endline;
     converges (fun x -> x / 2) 2 2 |> string_of_bool |> print_endline;