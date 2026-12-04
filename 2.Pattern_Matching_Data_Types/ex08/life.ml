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

(* EXERCICE PRECEDENT *)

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

let generate_helix = fun (n: int): helix -> (* Exercice précédent *)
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


(*  EXO 8 *)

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

let generate_rna = fun (h: helix): rna -> (* Exercice précédent *)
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

let rec print_triplets = fun (lst : (nucleobase * nucleobase * nucleobase) list) : unit ->
  match lst with
  | [] -> print_newline ()
  | (a, b, c) :: reste ->
      print_string ("(" ^ nucleobase_to_string a ^ ", "
                        ^ nucleobase_to_string b ^ ", "
                        ^ nucleobase_to_string c ^ ") ");
      print_triplets reste

let decode_arn = fun (rna: rna): protein ->
    let triplets = generate_bases_triplets rna in
    let rec build = fun (triplets: (nucleobase * nucleobase * nucleobase) list) (protein: protein): protein ->
        match triplets with
        | [] -> protein
        | (a, b, c) :: r ->
            match (a, b, c) with
                | (U, A, A) | (U, A, G) | (U, G, A) -> [Stop]
                | (G, C, A) | (G, C, C) | (G, C, G) | (G, C, U) -> Ala :: build r protein
                | (A, G, A) | (A, G, G) | (C, G, A) | (C, G, C) | (C, G, G) | (C, G, U) -> Arg :: build r protein
                | (A, A, C) | (A, A, U) -> Asn :: build r protein
                | (G, A, C) | (G, A, U) -> Asp :: build r protein
                | (U, G, C) | (U, G, U) -> Cys :: build r protein
                | (C, A, A) | (C, A, G) -> Gln :: build r protein
                | (G, A, A) | (G, A, G) -> Glu :: build r protein
                | (G, G, A) | (G, G, C) | (G, G, G) | (G, G, U) -> Gly :: build r protein
                | (C, A, C) | (C, A, U) -> His :: build r protein
                | (A, U, A) | (A, U, C) | (A, U, U) -> Ile :: build r protein
                | (C, U, A) | (C, U, C) | (C, U, G) | (C, U, U) | (U, U, A) | (U, U, G) -> Leu :: build r protein
                | (A, A, A) | (A, A, G) -> Lys :: build r protein
                | (A, U, G) -> Met :: build r protein
                | (U, U, C) | (U, U, U) -> Phe :: build r protein
                | (C, C, C) | (C, C, A) | (C, C, G) | (C, C, U) -> Pro :: build r protein
                | (U, C, A) | (U, C, C) | (U, C, G) | (U, C, U) | (A, G, U) | (A, G, C) -> Ser :: build r protein
                | (A, C, A) | (A, C, C) | (A, C, G) | (A, C, U) -> Thr :: build r protein
                | (U, G, G) -> Trp :: build r protein
                | (U, A, C) | (U, A, U) -> Tyr :: build r protein
                | (G, U, A) | (G, U, C) | (G, U, G) | (G, U, U) -> Val :: build r protein
                | _ -> build r protein
    in build triplets []


(*  Display *)

let generate_nucleotide = fun (base_azote: char): nucleotide ->
    match base_azote with
    | 'A' -> ("phosphate", "deoxyribose", A)
    | 'T' -> ("phosphate", "deoxyribose", T)
    | 'C' -> ("phosphate", "deoxyribose", C)
    | 'G' -> ("phosphate", "deoxyribose", G)
    | _ -> ("phosphate", "deoxyribose", None)

let string_to_helix = fun (s : string) : helix ->
  let rec conc = fun (i : int) : helix ->
    if i >= String.length s then []
    else generate_nucleotide (String.get s i) :: conc (i + 1)
  in
  conc 0



let rec rna_to_string = fun (r : rna) : string ->
  match r with
  | [] -> ""
  | b :: reste -> nucleobase_to_string b ^ rna_to_string reste

let aminoacid_to_string = fun (a : aminoacid) : string ->
  match a with
  | Stop -> "Stop"
  | Ala -> "Ala"
  | Arg -> "Arg"
  | Asn -> "Asn"
  | Asp -> "Asp"
  | Cys -> "Cys"
  | Gln -> "Gln"
  | Glu -> "Glu"
  | Gly -> "Gly"
  | His -> "His"
  | Ile -> "Ile"
  | Leu -> "Leu"
  | Lys -> "Lys"
  | Met -> "Met"
  | Phe -> "Phe"
  | Pro -> "Pro"
  | Ser -> "Ser"
  | Thr -> "Thr"
  | Trp -> "Trp"
  | Tyr -> "Tyr"
  | Val -> "Val"

let rec string_of_protein = fun (p : protein) : string ->
  match p with
  | [] -> ""
  | [a] -> aminoacid_to_string a
  | a :: reste -> aminoacid_to_string a ^ " - " ^ string_of_protein reste

let life = fun (brin: string) ->
    print_endline ("Helix      : " ^ brin);
    let helix = string_to_helix brin in
    let complementary_heli = complementary_helix helix in
    print_endline ("Comp Helix : " ^ helix_to_string complementary_heli);
    let rna = generate_rna helix in
    print_endline ("RNA        : " ^ rna_to_string rna);
    print_string "Triplets   : ";
    print_triplets (generate_bases_triplets rna);
    let proteins = decode_arn rna in
    print_endline ("Protéine   : " ^ string_of_protein proteins)



let () =
  print_endline "=== Exemple connu : Met - Ala - Phe - Stop ===";
  life "TACCGAAAGATT";
  print_endline "\n=== STOP au deuxième triplet ===";
  life "TACATTCGAAAG";
  print_endline "\n=== Longueur non multiple de 3 (dernier triplet ignoré) ===";
  life "TACCGAAA";
  print_endline "\n=== Caractères invalides ===";
  life "TAXCGA";
  print_endline "\n=== Chaîne vide ===";
  life "";
  print_endline "\n=== Hélice aléatoire de 30 bases ===";
  life (helix_to_string (generate_helix 30))