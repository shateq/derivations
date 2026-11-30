{
  description = "My derivations, templates and the world";

  outputs = inputs@{ self, nixpkgs }: let
    systems = [ "aarch64-darwin" "x86_64-linux" ];
    forAllSystems = nixpkgs.lib.genAttrs systems;
  in {
    packages = forAllSystems (system:
      import ./packages { pkgs = nixpkgs.legacyPackages.${system}; }
    );

    templates = import ./templates;
  };

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable-small";
}
