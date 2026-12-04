let print_list = fun (name : string) (lst : string list) : unit ->
  print_string (name ^ " :");
  List.iter (fun s -> print_string (" " ^ s)) lst;
  print_newline ()

let print_test = fun (name : string) (result : string) : unit ->
  print_endline (name ^ " = " ^ result)

let rec drawN = fun (deck : Deck.t) (n : int) : Deck.t ->
  if n = 0 then deck
  else
    let (_, rest) = Deck.drawCard deck in
    drawN rest (n - 1)

let () =
  print_endline "===== Deck.Card.Color =====";
  List.iter
    (fun c -> print_endline (Deck.Card.Color.toString c ^ " : " ^ Deck.Card.Color.toStringVerbose c))
    Deck.Card.Color.all;

  print_endline "\n===== Deck.Card.Value =====";
  List.iter
    (fun v -> print_endline (Printf.sprintf "%s : %s (%d)"
                               (Deck.Card.Value.toString v)
                               (Deck.Card.Value.toStringVerbose v)
                               (Deck.Card.Value.toInt v)))
    Deck.Card.Value.all;
  print_test "next T2" (Deck.Card.Value.toString (Deck.Card.Value.next Deck.Card.Value.T2));
  print_test "previous As" (Deck.Card.Value.toString (Deck.Card.Value.previous Deck.Card.Value.As));
  (try ignore (Deck.Card.Value.next Deck.Card.Value.As)
   with Invalid_argument msg -> print_endline ("Erreur attendue : " ^ msg));
  (try ignore (Deck.Card.Value.previous Deck.Card.Value.T2)
   with Invalid_argument msg -> print_endline ("Erreur attendue : " ^ msg));

  print_endline "\n===== Deck.Card =====";
  let asSpade   = Deck.Card.newCard Deck.Card.Value.As   Deck.Card.Color.Spade   in
  let asDiamond = Deck.Card.newCard Deck.Card.Value.As   Deck.Card.Color.Diamond in
  let tenHeart  = Deck.Card.newCard Deck.Card.Value.T10  Deck.Card.Color.Heart   in
  let jackClub  = Deck.Card.newCard Deck.Card.Value.Jack Deck.Card.Color.Club    in
  print_test "toString 10H" (Deck.Card.toString tenHeart);
  print_test "toStringVerbose JC" (Deck.Card.toStringVerbose jackClub);
  print_test "getValue JC" (Deck.Card.Value.toStringVerbose (Deck.Card.getValue jackClub));
  print_test "getColor JC" (Deck.Card.Color.toStringVerbose (Deck.Card.getColor jackClub));
  print_test "compare AS 10H" (string_of_int (Deck.Card.compare asSpade tenHeart));
  print_test "compare 10H AS" (string_of_int (Deck.Card.compare tenHeart asSpade));
  print_test "compare AS AD" (string_of_int (Deck.Card.compare asSpade asDiamond));
  print_test "max AD AS" (Deck.Card.toString (Deck.Card.max asDiamond asSpade));
  print_test "min 10H JC" (Deck.Card.toString (Deck.Card.min tenHeart jackClub));
  print_test "best [10H; AD; JC; AS]"
    (Deck.Card.toString (Deck.Card.best [tenHeart; asDiamond; jackClub; asSpade]));
  (try ignore (Deck.Card.best [])
   with Invalid_argument msg -> print_endline ("Erreur attendue : " ^ msg));
  print_test "isOf 10H Heart" (string_of_bool (Deck.Card.isOf tenHeart Deck.Card.Color.Heart));
  print_test "isSpade AS" (string_of_bool (Deck.Card.isSpade asSpade));
  print_test "isClub AS" (string_of_bool (Deck.Card.isClub asSpade));
  print_list "allSpades" (List.map Deck.Card.toString Deck.Card.allSpades);
  print_test "List.length Card.all" (string_of_int (List.length Deck.Card.all));

  print_endline "\n===== Deck.newDeck / toStringList =====";
  let deck1 = Deck.newDeck () in
  let deck2 = Deck.newDeck () in
  let names1 = Deck.toStringList deck1 in
  let names2 = Deck.toStringList deck2 in
  print_list "deck1" names1;
  print_list "deck2" names2;
  print_test "taille deck1" (string_of_int (List.length names1));
  print_test "deck1 <> deck2" (string_of_bool (names1 <> names2));
  let missing =
    List.filter (fun c -> not (List.mem (Deck.Card.toString c) names1)) Deck.Card.all in
  print_test "cartes manquantes" (string_of_int (List.length missing));

  print_endline "\n===== Deck.toStringListVerbose =====";
  List.iter print_endline (Deck.toStringListVerbose deck1);

  print_endline "\n===== Deck.drawCard =====";
  let (card, rest) = Deck.drawCard deck1 in
  print_test "carte tiree" (Deck.Card.toStringVerbose card);
  print_test "premiere carte de deck1" (List.hd names1);
  print_test "taille du reste" (string_of_int (List.length (Deck.toStringList rest)));
  let empty = drawN deck1 52 in
  print_test "taille apres 52 tirages" (string_of_int (List.length (Deck.toStringList empty)));
  (try ignore (Deck.drawCard empty)
   with Failure msg -> print_endline ("Erreur attendue : " ^ msg))