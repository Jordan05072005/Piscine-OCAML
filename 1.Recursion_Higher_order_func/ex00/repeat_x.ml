let repeat_x = fun (nbr: int): string ->
    if nbr < 0 then "Error"
    else begin
        let rec concatenation = fun (str: string) (n: int) ->
            if n <= 0 then ""
            else str ^ (concatenation str (n - 1))
        in concatenation "x"  nbr
    end

let () =
    repeat_x (-1) |> print_endline;
    repeat_x (0) |> print_endline;
    repeat_x (1) |> print_endline;
    repeat_x (2) |> print_endline;
    repeat_x (5) |> print_endline
