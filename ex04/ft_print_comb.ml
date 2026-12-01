let ft_print_comb = fun (): unit ->
    let rec bcl = fun a b c ->
        if a != b && b != c && a != c && a < b && b < c then
        print_char(a);print_char(b);print_char(c);
        if a == '7' && b == '8' && c == '9' then print_string("\n")
        else print_string(", ");
        if c < '9' then bcl a b (Char.chr (Char.code c + 1))
        else if b < '8' then bcl a (Char.chr (Char.code b + 1)) (Char.chr (Char.code b + 2))
        else if a < '7' then bcl (Char.chr (Char.code a + 1)) (Char.chr (Char.code a + 2)) (Char.chr (Char.code a + 3))
    in bcl '0' '1' '2'

let () =
    ft_print_comb ()
