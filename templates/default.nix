rec {
  default = parts;

  c = {
    path = ./c;
    description = "C project";
  };

  parts = {
    path = ./parts;
    description = "Flake-parts devShell flake";
  };

  ocaml-dune = {
    path = ./ocaml-dune;
    description = "Plain dune Ocaml project";
  };

  ocaml = ocaml-dune;
}
