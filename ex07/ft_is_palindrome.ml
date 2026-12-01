let ft_is_palindrome = fun (str: string): bool ->
    let rec check = fun (s: string) (i: int) ->
        if i >= String.length s / 2 then true
        else if String.get s i <> String.get s (String.length s - 1 - i) then false
        else check s (i + 1)
    in check str 0

let () =
    print_endline (if ft_is_palindrome "radar" then "true" else "false");
    print_endline (if ft_is_palindrome "madam" then "true" else "false");
    print_endline (if ft_is_palindrome "car" then "true" else "false");
    print_endline (if ft_is_palindrome "" then "true" else "false");
