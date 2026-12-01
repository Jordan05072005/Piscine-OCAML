let ft_print_alphabet = fun (): unit ->
    let rec f = fun c ->
        print_char(c); if c < 'z' then f( char_of_int (int_of_char c + 1)) else print_char('\n');
    in f 'a'

let () =
    ft_print_alphabet ();
