let print_cards = fun (name : string) (cards : Card.t list) : unit ->
  print_endline (name ^ " :"
                 ^ List.fold_left (fun acc c -> acc ^ " " ^ Card.toString c) "" cards)

let print_test = fun (name : string) (result : string) : unit ->
  print_endline (name ^ " = " ^ result)

let () =
  print_endline "===== Card.Color =====";
  List.iter
    (fun c -> print_endline (Card.Color.toString c ^ " : " ^ Card.Color.toStringVerbose c))
    Card.Color.all;

  print_endline "\n===== Card.Value =====";
  List.iter
    (fun v -> print_endline (Printf.sprintf "%s : %s (%d)"
                               (Card.Value.toString v)
                               (Card.Value.toStringVerbose v)
                               (Card.Value.toInt v)))
    Card.Value.all;
  print_test "next T2" (Card.Value.toString (Card.Value.next Card.Value.T2));
  print_test "next King" (Card.Value.toString (Card.Value.next Card.Value.King));
  print_test "previous As" (Card.Value.toString (Card.Value.previous Card.Value.As));
  print_test "previous T3" (Card.Value.toString (Card.Value.previous Card.Value.T3));
  (try ignore (Card.Value.next Card.Value.As)
   with Invalid_argument msg -> print_endline ("Erreur attendue : " ^ msg));
  (try ignore (Card.Value.previous Card.Value.T2)
   with Invalid_argument msg -> print_endline ("Erreur attendue : " ^ msg));

  print_endline "\n===== Card : creation / toString =====";
  let asSpade   = Card.newCard Card.Value.As   Card.Color.Spade   in
  let asDiamond = Card.newCard Card.Value.As   Card.Color.Diamond in
  let tenHeart  = Card.newCard Card.Value.T10  Card.Color.Heart   in
  let jackClub  = Card.newCard Card.Value.Jack Card.Color.Club    in
  let sevenDiam = Card.newCard Card.Value.T7   Card.Color.Diamond in
  let twoClub   = Card.newCard Card.Value.T2   Card.Color.Club    in
  print_test "toString 10H" (Card.toString tenHeart);
  print_test "toString KD"
    (Card.toString (Card.newCard Card.Value.King Card.Color.Diamond));
  print_test "toStringVerbose 7D" (Card.toStringVerbose sevenDiam);
  print_test "toStringVerbose JC" (Card.toStringVerbose jackClub);
  print_test "toStringVerbose AS" (Card.toStringVerbose asSpade);

  print_endline "\n===== getValue / getColor =====";
  print_test "getValue JC" (Card.Value.toStringVerbose (Card.getValue jackClub));
  print_test "getColor JC" (Card.Color.toStringVerbose (Card.getColor jackClub));

  print_endline "\n===== Listes de cartes =====";
  print_cards "allSpades"   Card.allSpades;
  print_cards "allHearts"   Card.allHearts;
  print_cards "allDiamonds" Card.allDiamonds;
  print_cards "allClubs"    Card.allClubs;
  print_test "List.length all" (string_of_int (List.length Card.all));

  print_endline "\n===== compare =====";
  print_test "compare AS 10H" (string_of_int (Card.compare asSpade tenHeart));
  print_test "compare 2C JC"  (string_of_int (Card.compare twoClub jackClub));
  print_test "compare AS AD"  (string_of_int (Card.compare asSpade asDiamond));

  print_endline "\n===== max / min =====";
  print_test "max 10H JC" (Card.toString (Card.max tenHeart jackClub));
  print_test "min 10H JC" (Card.toString (Card.min tenHeart jackClub));
  print_test "max AS AD (egalite)" (Card.toString (Card.max asSpade asDiamond));
  print_test "max AD AS (egalite)" (Card.toString (Card.max asDiamond asSpade));
  print_test "min AD AS (egalite)" (Card.toString (Card.min asDiamond asSpade));

  print_endline "\n===== best =====";
  print_test "best [10H; AS; 2C; AD]"
    (Card.toString (Card.best [tenHeart; asSpade; twoClub; asDiamond]));
  print_test "best [10H; AD; 2C; AS]"
    (Card.toString (Card.best [tenHeart; asDiamond; twoClub; asSpade]));
  print_test "best [7D]" (Card.toString (Card.best [sevenDiam]));
  (try ignore (Card.best [])
   with Invalid_argument msg -> print_endline ("Erreur attendue : " ^ msg));

  print_endline "\n===== isOf / isSpade / ... =====";
  print_test "isOf 10H Heart" (string_of_bool (Card.isOf tenHeart Card.Color.Heart));
  print_test "isOf 10H Spade" (string_of_bool (Card.isOf tenHeart Card.Color.Spade));
  print_test "isSpade AS"     (string_of_bool (Card.isSpade asSpade));
  print_test "isHeart AS"     (string_of_bool (Card.isHeart asSpade));
  print_test "isDiamond 7D"   (string_of_bool (Card.isDiamond sevenDiam));
  print_test "isClub JC"      (string_of_bool (Card.isClub jackClub))
