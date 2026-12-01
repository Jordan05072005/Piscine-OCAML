let rec hfs_f = fun (n: int) ->
    if n < 0 then -1
    else if n == 0 then 1
    else n - hfs_m (hfs_f (n - 1))
and hfs_m = fun (n: int) ->
    if n < 0 then -1
    else if n == 0 then 0
    else n - hfs_f (hfs_m (n - 1))

let () =
    hfs_m 0 |> print_int; print_newline ();
    hfs_f 0 |> print_int; print_newline ();
    hfs_m 4 |> print_int; print_newline ();
    hfs_f 4 |> print_int; print_newline ();
