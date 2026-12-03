type phosphate = string
type deoxyribose = string
type nucleobase = A | T | C | G | U | None
type nucleotide = ( phosphate * deoxyribose * nucleobase)
type helix = nucleotide list
type rna = nucleobase list

let nucleobase_to_string = fun (b : nucleobase) : string ->
  match b with
  | A -> "A"
  | T -> "T"
  | C -> "C"
  | G -> "G"
  | U -> "U"
  | None -> "None"

let rec rna_to_string = fun (r : rna) : string ->
  match r with
  | [] -> ""
  | b :: reste -> nucleobase_to_string b ^ rna_to_string reste

let generate_rna = fun (h: helix): rna ->
    let rec acc = fun (h: helix) (comp: rna) ->
        match h with
        | [] -> comp
        | (p, d, n) :: t ->
            match n with
                | A -> U :: acc t comp
                | T -> A :: acc t comp
                | C -> G :: acc t comp
                | G -> C :: acc t comp
                | _ -> None :: acc t comp

    in acc h []

let () =
    let helix : helix = [
      ("phosphate", "deoxyribose", A);
      ("phosphate", "deoxyribose", T);
      ("phosphate", "deoxyribose", C);
      ("phosphate", "deoxyribose", G);
      ("phosphate", "deoxyribose", A)
    ] in
    rna_to_string (generate_rna helix) |> print_string; print_char('\n');
