let ft_rot_n = fun (n: int) (str: string): string ->
    let conv = fun (c: char) (n: int): char ->
        if c >= 'a' && c <= 'z' then
            if int_of_char c + n > int_of_char 'z' then
                char_of_int ((int_of_char (c) + n) mod (int_of_char 'z' + 1) + int_of_char 'a')
            else
                char_of_int (int_of_char c + n)
        else if c >= 'A' && c <= 'Z' then
            if int_of_char c + n > int_of_char 'Z' then
                char_of_int ((int_of_char (c) + n) mod (int_of_char 'Z' + 1) + int_of_char 'A')
            else
                char_of_int (int_of_char c + n)
        else
            c
    in String.map (fun c -> conv c n) str

let () =
  ft_rot_n 1 "abcdefghijklmnopqrstuvwxyz" |> print_endline;
  ft_rot_n 13 "abcdefghijklmnopqrstuvwxyz" |> print_endline;
  ft_rot_n 42 "0123456789" |> print_endline;
  ft_rot_n 2 "OI2EAS67B9" |> print_endline;
  ft_rot_n 0 "Damned !" |> print_endline;
  ft_rot_n 42 "" |> print_endline;
  ft_rot_n 1 "NBzlk qnbjr !" |> print_endline