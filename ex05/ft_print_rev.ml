let ft_print_rev = fun (str : string): unit ->
    let rec reverse = fun (s: string) (i: int) ->
        if i < 0 then print_char('\n')
        else begin print_char(String.get s i); reverse s (i - 1) end
    in reverse str (String.length str - 1)
let () =
    ft_print_rev "Hello world!";
    ft_print_rev "";
