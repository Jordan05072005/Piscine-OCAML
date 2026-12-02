let rec ft_sum = fun (f: int -> float) (i: int) (n: int): float ->
    if i > n then nan
    else begin
        let rec s = fun (f: int -> float) (i: int) (n: int) (total: float): float ->
            if i > n then total
            else s f (i + 1) n (total +. f i)
        in s f i n (0.0)
    end


let () =
    ft_sum (fun i -> float_of_int (i * i)) 1 10 |> string_of_float |> print_endline;
    ft_sum (fun i -> float_of_int (i * i)) 100 10 |> string_of_float |> print_endline;
