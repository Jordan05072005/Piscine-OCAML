let rec ackermann = fun (m: int) (n: int) ->
    if m == 0 then n + 1
    else if m > 0  && n == 0 then ackermann (m - 1) 1
    else if m > 0 && n > 0 then ackermann (m-1) (ackermann m (n - 1))
    else -1

let () =
    ackermann (-1) 7 |> print_int; print_newline ();
    ackermann 0 0 |> print_int; print_newline ();
    ackermann 2 3 |> print_int; print_newline ();
    ackermann 4 1 |> print_int; print_newline ();
    ackermann 4 2 |> print_int; print_newline ();
