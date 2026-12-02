let ft_print_comb = fun (): unit ->
    let rec bcl = fun a b c ->
        if a != b && b != c && a != c && a < b && b < c then
        print_int(a);print_int(b);print_int(c);
        if a == 7 && b == 8 && c == 9 then print_string("\n")
        else print_string(", ");
        if c < 9 then bcl a b (c + 1)
        else if b < 8 then bcl a ( b + 1 ) ( b + 2)
        else if a < 7 then bcl (a + 1) ( a + 2) ( a + 3 )
    in bcl 0 1 2

let () =
    ft_print_comb ()
