{ stdenv }:
stdenv.mkDerivation {
  pname = "my-c-project";
  version = "0.1.0";
  src = ./.;
}
