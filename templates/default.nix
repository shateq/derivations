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
}
