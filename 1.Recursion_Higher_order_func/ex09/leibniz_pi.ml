let leibniz_pi= fun (delta: float): int ->
    if delta < 0. then -1
    else begin
        let f = fun (i : int) -> ((-1.) ** float_of_int i) /. float_of_int (2 * i + 1) in
        let rec s = fun (f: int -> float) (i: int) (delta: float) (total: float): int ->
            let abs = fun (x: float): float -> if x < 0.0 then -.x else x in
            let pi = (4. *. atan 1.) in
            let value = abs (4. *. total) in
            if value -. delta < pi && value +. delta > pi then i
            else s f (i + 1) delta (total +. f i)
        in s f 0 delta (0.0)
    end

let () =
    leibniz_pi (0.5) |> Printf.printf "%d\n";
    leibniz_pi (0.1) |> Printf.printf "%d\n";
    leibniz_pi (0.01) |> Printf.printf "%d\n";
