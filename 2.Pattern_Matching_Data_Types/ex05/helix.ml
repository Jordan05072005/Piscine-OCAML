type phosphate = string
type deoxyribose = string
type nucleobase = A | T | C | G | None
type nucleotide = ( phosphate * deoxyribose * nucleobase)
type helix = nucleotide list

let nucleobase_to_string = fun (n: nucleobase): string ->
    match n with
    | A -> "A"
    | T -> "T"
    | C -> "C"
    | G -> "G"
    | None -> "None"

let generate_helix = fun (n: int): helix ->
    Random.self_init (); (* Modifier la seed de random *)
    let rec build = fun (n: int) (acc: helix): helix ->
        if (n <= 0) then acc
        else begin
            match Random.int 4 with
            | 0 -> build (n - 1) (("phosphate", "deoxyribose", A) :: acc)
            | 1 -> build (n - 1) (("phosphate", "deoxyribose", T) :: acc)
            | 2 -> build (n - 1) (("phosphate", "deoxyribose", C) :: acc)
            | _ -> build (n - 1) (("phosphate", "deoxyribose", G) :: acc)
        end
    in build n []

let helix_to_string = fun (h: helix) ->
    let rec conc = fun (h: helix) (acc: string): string ->
        match h with
        | [] -> acc
        | (p, d, n) :: t ->
            conc t (acc ^ (nucleobase_to_string n))
    in conc h ""

let complementary_helix = fun (h: helix): helix ->
    let rec acc = fun (h: helix) (comp:helix) ->
        match h with
        | [] -> comp
        | (p, d, n) :: t ->
            match n with
                | A -> ("phosphate", "deoxyribose", T) :: acc t comp
                | T -> ("phosphate", "deoxyribose", A) :: acc t comp
                | C -> ("phosphate", "deoxyribose", G) :: acc t comp
                | G -> ("phosphate", "deoxyribose", C) :: acc t comp
                | _ -> ("phosphate", "deoxyribose", None) :: acc t comp

    in acc h []

let () =
    let helix = generate_helix 10 in
    List.iter (fun (p, d, n) -> Printf.printf "(%s, %s, %s) " p d (match n with A -> "A" | T -> "T" | C -> "C" | G -> "G" | None -> "None")) helix;
    print_newline ();
    helix_to_string helix |> print_string; print_char('\n');
    helix_to_string (complementary_helix helix) |> print_string; print_char('\n');
