let rec ft_sum = fun (f: int -> float) (i: int) (n: int) ->
    if i > n then nan
    else if (i = n) then f i
    else f i + ft_sum f (i + 1) n