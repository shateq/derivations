{
  description = "Flake-parts flake template";

  inputs = {
    flake-parts.url = "github:hercules-ci/flake-parts";
    # nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable-small";
    nixpkgs.url = "github:NixOS/nixpkgs";
  };

  outputs = inputs@{ self, ... }:
    inputs.flake-parts.lib.mkFlake { inherit inputs; } {
      systems = [ 
        "x86_64-linux"
        "aarch64-linux" 
        "aarch64-darwin"
      ];

      imports = [ ];

      flake = { };

      perSystem = { pkgs, ... }: {
        devShells.default = pkgs.mkShell {
          buildInputs = with pkgs; [
            #stub
          ];
        };
      };

    };
}
