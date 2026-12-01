let rec iter = fun (f: int -> int) (x: int) (n: int): int  ->
    if n < 0 then -1
    else if n == 0 then x
    else iter f (f x) (n - 1)

let () =
    iter (fun x -> x * x) 2 4 |> print_int; print_newline ();
    iter (fun x -> x * 2) 2 4 |> print_int; print_newline ();
