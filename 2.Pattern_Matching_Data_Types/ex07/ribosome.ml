type phosphate = string
type deoxyribose = string
type nucleobase = A | T | C | G | U | None
type nucleotide = ( phosphate * deoxyribose * nucleobase)
type helix = nucleotide list
type rna = nucleobase list
type aminoacid =
  | Stop
  | Ala | Arg | Asn | Asp | Cys
  | Gln | Glu | Gly | His | Ile
  | Leu | Lys | Met | Phe | Pro
  | Ser | Thr | Trp | Tyr | Val

type protein = aminoacid list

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

let generate_bases_triplets = fun (rna: rna): (nucleobase * nucleobase * nucleobase) list ->
    let rec acc = fun (rna: rna) (triplet: (nucleobase * nucleobase * nucleobase) list): (nucleobase * nucleobase * nucleobase) list ->
        match rna with
        | [] -> triplet
        | [a] -> triplet
        | [a; b] -> triplet
        | a :: b :: c :: t -> (a, b, c) :: acc t triplet
    in acc rna []

let decode_arn = fun (rna: rna): protein ->
    let triplets = generate_bases_triplets rna in
    let rec build = fun (triplets: (nucleobase * nucleobase * nucleobase) list) (protein: protein): protein ->
        match triplets with
        | (a, b, c) :: r ->
            match (a, b, c) with
                | (U, A, A) ->
                | (U, A, A) ->
                | (U, A, A) ->
                | (U, A, A) ->


(*  Display *)

let nucleobase_to_string = fun (b : nucleobase) : string ->
  match b with
  | A -> "A"
  | T -> "T"
  | C -> "C"
  | G -> "G"
  | U -> "U"
  | None -> "None"

let helix_to_string = fun (h: helix) ->
    let rec conc = fun (h: helix) (acc: string): string ->
        match h with
        | [] -> acc
        | (p, d, n) :: t ->
            conc t (acc ^ (nucleobase_to_string n))
    in conc h ""

let rec print_triplets = fun (lst : (nucleobase * nucleobase * nucleobase) list) : unit ->
  match lst with
  | [] -> print_newline ()
  | (a, b, c) :: reste ->
      print_string ("(" ^ nucleobase_to_string a ^ ", "
                        ^ nucleobase_to_string b ^ ", "
                        ^ nucleobase_to_string c ^ ") ");
      print_triplets reste

let rec rna_to_string = fun (r : rna) : string ->
  match r with
  | [] -> ""
  | b :: reste -> nucleobase_to_string b ^ rna_to_string reste

let () =
  let helix : helix = generate_helix 10 in
  print_endline ("ADN      : " ^ helix_to_string helix);
  let rna = generate_rna helix in
  print_endline ("ARN      : " ^ rna_to_string rna);
  print_string "Triplets : ";
  print_triplets (generate_bases_triplets rna)
