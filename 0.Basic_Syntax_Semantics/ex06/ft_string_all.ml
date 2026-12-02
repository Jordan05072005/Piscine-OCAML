let ft_string_all = fun (f: char -> bool) (str: string): bool ->
    let rec check  = fun (f: char -> bool) (s: string) (i: int) ->
        if i < 0 then true
        else begin (f (String.get s i)) && (check f s (i - 1)) end
    in check f str (String.length str - 1)

let () =
  let is_digit c = c >= '0' && c <= '9' in
  let test s =
    print_endline (if ft_string_all is_digit s then "true" else "false")
  in
  test "12345";
  test "123a5";
  test ""