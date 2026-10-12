{
  description = "Flake-parts flake template";

  inputs = {
    # nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable-small";
    nixpkgs.url = "github:NixOS/nixpkgs";
    flake-parts.url = "github:hercules-ci/flake-parts";
  };

outputs = inputs@{ self, flake-parts, ... }:
  flake-parts.lib.mkFlake { inherit inputs; } {
    systems = [ "x86_64-linux", "aarch64-darwin", "aarch64-linux" ];

    flake = {
    };

    perSystem = { config, pkgs, ... }: {
      devShells.default = pkgs.mkShell {
        buildInputs = with pkgs; [
        ];
      };

    };

  };
}
