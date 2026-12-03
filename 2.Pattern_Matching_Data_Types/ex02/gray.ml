let rec successor = fun (s: string) (counter: int): string ->
    if counter < 0 then s
    else begin
        if String.get s (counter) == '0' then
            String.mapi (fun i x -> if i = counter then '1' else x) s
        else
            successor (String.mapi (fun i x -> if i = counter then '0' else x) s) (counter - 1)
    end


let to_gray = fun (s: string): string ->
    let dec = ("0" ^ String.sub s 0 (String.length s - 1)) in
    String.mapi (fun i c -> if c = String.get dec i then '0' else '1') s (* XOR *)


let gray = fun (n: int): unit ->
    if n <= 0 then ()
    else begin
        let bin = String.make n '0' in
        let rec acc = fun (s: string): unit ->
            print_string (to_gray s);print_string " ";
            if (String.exists (fun c -> c = '0') s) then acc (successor s (String.length s - 1))
            else print_string ("\n")
        in acc bin
    end

let () =
    gray 0;
    gray 1;
    gray 2;
    gray 3;
    gray 5;

(* 00001 gray ->  00001 Xor 00000 (base decaler a droite) *)