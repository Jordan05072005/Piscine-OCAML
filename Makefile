clean:
	rm -f */ex*/*.cmi */ex*/*.cmo */ex*/*.cmx */ex*/*.o */ex*/*.out

clean-env:
	rm -rf .idea
	rm -rf ../ocaml/
	rm -rf .opam-root
	rm -rf _opam

.PHONY: clean