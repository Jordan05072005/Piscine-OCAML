let () =
    let rec display = fun (color: Color.t list): unit ->
        match color with
            | [] -> ()
            | Color.Spade :: r -> print_endline (Color.toStringVerbose Color.Spade);display r;
            | Color.Heart :: r -> print_endline (Color.toStringVerbose Color.Heart);display r;
            | Color.Diamond :: r -> print_endline (Color.toStringVerbose Color.Diamond);display r;
            | Color.Club :: r -> print_endline (Color.toStringVerbose Color.Club); display r; in
    display Color.all;
    print_endline (Color.toString Color.Spade);          (* S *)
    print_endline (Color.toStringVerbose Color.Heart)    (* Heart *)