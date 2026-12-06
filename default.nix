let
  nixpkgs = fetchTarball "https://github.com/NixOS/nixpkgs/tarball/nixos-26.11";
  pkgs = import nixpkgs { };

  libdigidocpp = pkgs.callPackage ./libdigidocpp.nix { };
in
{
  inherit libdigidocpp;

  digidoc4client = pkgs.callPackage ./digidoc4client.nix {
    inherit libdigidocpp;
  };
}
