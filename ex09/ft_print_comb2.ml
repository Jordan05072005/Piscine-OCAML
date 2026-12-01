let ft_print_comb2 = fun () ->
    let rec display = fun (a: int) (b: int) ->
        if a < b && a != b then begin
            if a < 10 then
                print_char '0';
            print_int a; print_char ' ';
            if b < 10 then
                print_char '0';
            print_int b;
            if (a != 98 || b != 99) then
                print_char ',' ;print_char ' ';
        end;
        if (a != 98 || b != 99) then
           display (if b == 99 then a + 1 else a) ( if b != 99 then b + 1 else 0)
    in display 0 1;
    print_char '\n'

let () =
  ft_print_comb2 ();
