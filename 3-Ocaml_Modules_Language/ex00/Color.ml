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
