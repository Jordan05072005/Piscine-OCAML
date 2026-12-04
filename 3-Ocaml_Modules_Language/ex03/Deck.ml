module Card =
struct
    module Color =
    struct
        type t = Spade | Heart | Diamond | Club

        let all = [Spade; Heart; Diamond; Club]

        let toString = fun (col: t): string ->
            match col with
                | Spade -> "S"
                | Heart -> "H"
                | Diamond -> "D"
                | Club -> "C"

        let toStringVerbose = fun (col: t): string ->
            match col with
                | Spade -> "Spade"
                | Heart -> "Heart"
                | Diamond -> "Diamond"
                | Club -> "Club"
    end

    module Value =
    struct
        type t = T2 | T3 | T4 | T5 | T6 | T7 | T8 | T9 | T10 | Jack | Queen | King | As

        let all = [T2; T3; T4; T5; T6; T7; T8; T9; T10; Jack; Queen; King; As]

        let toInt = fun (value : t) : int ->
          match value with
          | T2 -> 1
          | T3 -> 2
          | T4 -> 3
          | T5 -> 4
          | T6 -> 5
          | T7 -> 6
          | T8 -> 7
          | T9 -> 8
          | T10 -> 9
          | Jack -> 10
          | Queen -> 11
          | King -> 12
          | As -> 13

        let toString = fun (value : t) : string ->
          match value with
          | T2 -> "2"
          | T3 -> "3"
          | T4 -> "4"
          | T5 -> "5"
          | T6 -> "6"
          | T7 -> "7"
          | T8 -> "8"
          | T9 -> "9"
          | T10 -> "10"
          | Jack -> "J"
          | Queen -> "Q"
          | King -> "K"
          | As -> "A"

        let toStringVerbose = fun (value : t) : string ->
          match value with
          | T2 -> "2"
          | T3 -> "3"
          | T4 -> "4"
          | T5 -> "5"
          | T6 -> "6"
          | T7 -> "7"
          | T8 -> "8"
          | T9 -> "9"
          | T10 -> "10"
          | Jack -> "Jack"
          | Queen -> "Queen"
          | King -> "King"
          | As -> "As"

        let next = fun (value : t) : t ->
          match value with
          | T2 -> T3
          | T3 -> T4
          | T4 -> T5
          | T5 -> T6
          | T6 -> T7
          | T7 -> T8
          | T8 -> T9
          | T9 -> T10
          | T10 -> Jack
          | Jack -> Queen
          | Queen -> King
          | King -> As
          | As -> invalid_arg "Value.next: As has no next value"

        let previous = fun (value : t) : t ->
          match value with
          | T2 -> invalid_arg "Value.previous: T2 has no previous value"
          | T3 -> T2
          | T4 -> T3
          | T5 -> T4
          | T6 -> T5
          | T7 -> T6
          | T8 -> T7
          | T9 -> T8
          | T10 -> T9
          | Jack -> T10
          | Queen -> Jack
          | King -> Queen
          | As -> King
    end
    type t = (Value.t * Color.t)

    let newCard = fun (value: Value.t) (color: Color.t): t ->
        (value, color)

    let allOf = fun (color : Color.t) : t list ->
      List.map (fun (v : Value.t) : t -> newCard v color) Value.all

    let allSpades : t list = allOf Color.Spade
    let allHearts : t list = allOf Color.Heart
    let allDiamonds : t list = allOf Color.Diamond
    let allClubs : t list = allOf Color.Club

    let all : t list = allSpades @ allHearts @ allDiamonds @ allClubs

    let getValue = fun (card : t) : Value.t ->
      match card with
      | (v, _) -> v

    let getColor = fun (card : t) : Color.t ->
      match card with
      | (_, c) -> c

    let toString = fun (card: t): string ->
        Value.toString (getValue card) ^ Color.toString (getColor card)

    let toStringVerbose = fun (card: t): string ->
        "Card(" ^ Value.toStringVerbose (getValue card)^ ", " ^ Color.toStringVerbose (getColor card) ^ ")"

    (*  a < b : -1 ; a = b: 0; a > b: 1*)
    let compare = fun (card1: t) (card2: t): int ->
        if Value.toInt (getValue card1) > Value.toInt (getValue card2) then 1
        else if Value.toInt (getValue card1) < Value.toInt (getValue card2) then -1
        else 0

    let min = fun (card1: t) (card2: t): t ->
        if compare card1 card2 = 1 then card2
        else card1

    let max = fun (card1: t) (card2: t): t ->
        if compare card1 card2 = -1 then card2
            else card1

    let best = fun (deck: t list): t ->
        if List.length deck = 0 then invalid_arg "Deck vide"
        else List.fold_left (fun acc x -> if Value.toInt (getValue acc) < Value.toInt (getValue x) then x else acc) (List.hd deck) deck

    let isOf = fun (card: t) (color: Color.t): bool ->
        if getColor card = color then true
        else false

    let isSpade = fun (card: t): bool ->
        if getColor card = Color.Spade then true
        else false

    let isHeart = fun (card: t): bool ->
        if getColor card = Color.Heart then true
        else false

    let isDiamond = fun (card: t): bool ->
        if getColor card = Color.Diamond then true
        else false

    let isClub = fun (card: t): bool ->
        if getColor card = Color.Club then true
        else false
end

type t = Card.t list

let newDeck = fun (): t ->
    Random.self_init ();
    let rec build = fun (deckBase: t) (deck: t) ->
        if List.length deckBase == 0 then deck
        else begin
            let card = List.nth deckBase (Random.int (List.length deckBase)) in
            build (List.filter (fun c -> c <> card) deckBase) (card :: deck)
        end
    in build Card.all []


let toStringList = fun (deck: t): string list ->
    let rec build = fun (deck: t): string list ->
        match deck with
            | [] -> []
            | a :: r -> Card.toString a :: build r
    in build deck

let toStringListVerbose = fun (deck: t): string list ->
    let rec build = fun (deck: t): string list ->
        match deck with
            | [] -> []
            | a :: r -> Card.toStringVerbose a :: build r
    in build deck

let drawCard = fun (deck: t): (Card.t * t) ->
    if List.length deck == 0 then raise (Failure "Deck vide")
    else begin
        let card = List.nth deck 0 in
        (card, (List.filter (fun c -> c <> card) deck))
    end
