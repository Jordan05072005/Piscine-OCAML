let ft_test_sign = fun x: unit ->
  if x >= 0 then print_endline ("positive") else print_endline ("negative")

let () =
  ft_test_sign 42;
  ft_test_sign (-7);
  ft_test_sign 0;
