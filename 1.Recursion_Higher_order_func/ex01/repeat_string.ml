let repeat_string = fun ?(str: string = "x") (nbr: int) : string ->
    if nbr < 0 then "Error"
    else begin
        let rec concatenation = fun (str: string) (n: int) ->
            if n <= 0 then ""
            else str ^ (concatenation str (n - 1))
        in concatenation str   nbr
    end

let () =
    repeat_string (-1) |> print_endline;
    repeat_string (0) |> print_endline;
    repeat_string ~str:"Toto" 1 |> print_endline;
    repeat_string 2 |> print_endline;
    repeat_string ~str:"a" 5 |> print_endline;
    repeat_string ~str:"what" (3) |> print_endline
