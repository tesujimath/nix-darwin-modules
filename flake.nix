{
  description = "Simon Guest's Nix Darwin modules";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs = { self, nixpkgs }:
    let
      darwinSystems = [ "x86_64-darwin" "aarch64-darwin" ];
      forAllSystems = nixpkgs.lib.genAttrs darwinSystems;
    in
    {
      darwinModules.default = {
        imports = [
          ./modules/sf-mono-font
        ];
      };

      packages = forAllSystems (system:
        let
          pkgs = import nixpkgs {
            inherit system;
            config.allowUnfreePredicate = pkg: nixpkgs.lib.getName pkg == "sf-mono-font";
          };
        in
        {
          sf-mono-font = pkgs.callPackage ./modules/sf-mono-font/package.nix { };
        });
    };
}
