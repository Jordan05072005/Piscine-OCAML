type phosphate = string
type deoxyribose = string
type nucleobase = A | T | C | G | None
(*
    type boolean = true | false -> valeur donnée pour un type crée, true or false ne correspond a rien.
    En ocaml bool n'est pas un sous type de int, true != 1
*)



type nucleotide = ( phosphate * deoxyribose * nucleobase)

let generate_nucleotide = fun (base_azote: char): nucleotide ->
    match base_azote with
    | 'A' -> ("phosphate", "deoxyribose", A)
    | 'T' -> ("phosphate", "deoxyribose", T)
    | 'C' -> ("phosphate", "deoxyribose", C)
    | 'G' -> ("phosphate", "deoxyribose", G)
    | _ -> ("phosphate", "deoxyribose", None)

let () =
    let lst = ['A'; 'T'; 'C'; 'G'; 'X'] in
    let nucleotides = List.map generate_nucleotide lst in
    List.iter (fun (p, d, n) -> Printf.printf "(%s, %s, %s) " p d (match n with A -> "A" | T -> "T" | C -> "C" | G -> "G" | None -> "None")) nucleotides;
    print_newline ()
