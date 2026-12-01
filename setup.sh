#!/bin/bash
ENV_DIR="$(pwd)/ocaml"
export PATH="$ENV_DIR/bin:$PATH"
export OPAMROOT="$ENV_DIR/root"

if [ ! -x "$ENV_DIR/bin/opam" ]; then
    mkdir -p "$ENV_DIR/bin"
    curl -fsSL -o "$ENV_DIR/bin/opam" \
        https://github.com/ocaml/opam/releases/download/2.3.0/opam-2.3.0-x86_64-linux
    chmod +x "$ENV_DIR/bin/opam"
fi

if [ ! -d "$OPAMROOT" ]; then
    opam init -y --bare --disable-sandboxing --no-setup
fi

if [ ! -d "$ENV_DIR/_opam" ]; then
    opam switch create "$ENV_DIR" 5.2.0 -y
fi

eval $(opam env --switch="$ENV_DIR" --set-switch)
opam install dune utop ocaml-lsp-server ocamlformat -y