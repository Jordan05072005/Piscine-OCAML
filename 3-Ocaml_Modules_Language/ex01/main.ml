let () =
  let rec display = fun (values : Value.t list) : unit ->
    match values with
    | [] -> ()
    | v :: r ->
        print_endline (Value.toString v ^ " : "
                       ^ Value.toStringVerbose v
                       ^ " (" ^ string_of_int (Value.toInt v) ^ ")");
        display r
  in
  display Value.all;
  print_endline "---";
  print_endline ("next T2 = " ^ Value.toString (Value.next Value.T2));
  print_endline ("next King = " ^ Value.toString (Value.next Value.King));
  print_endline ("previous As = " ^ Value.toString (Value.previous Value.As));
  print_endline ("previous T3 = " ^ Value.toString (Value.previous Value.T3));
  print_endline ("next As = " ^ Value.toString (Value.next Value.As));
(*  print_endline ("previous T2 = " ^ Value.toString (Value.previous Value.T2)) *)
