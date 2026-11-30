{ pkgs }: {
  fcast = pkgs.callPackage ./fcast-receiver.nix { };
}
