let rec fibonacci = fun (n: int) ->
    if n < 0 then -1
    else begin
          let rec fibo = fun (n: int) (base: int) (fibo1: int) (fibo2: int) ->
              if base == 0 then fibo n (base + 1) 0 0
              else if base == 1 then fibo n (base + 1) 0 1
              else if base >= n then (fibo1 + fibo2)
              else fibo n (base + 1) fibo2 (fibo1 + fibo2)
          in fibo n 0 0 0
    end


let () =
    fibonacci (-42) |> print_int; print_newline ();
    fibonacci 1 |> print_int; print_newline ();
    fibonacci 3 |> print_int; print_newline ();
    fibonacci 6 |> print_int; print_newline ();


