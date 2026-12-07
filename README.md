# Simon Guest's nix-darwin modules

This set of [nix-darwin](https://github.com/nix-darwin/nix-darwin) modules is in active use by the author.  See the [nix-darwin config repo](https://github.com/tesujimath/nix-darwin) for an example of use.

## Usage

The flake exports `darwinModules.default`, which imports all the modules here.  Every module is disabled by default, so enable what you want under `tesujimath`.

```nix
{
  inputs = {
    tesujimath-modules = {
      url = "github:tesujimath/nix-darwin-modules";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { nix-darwin, tesujimath-modules, ... }: {
    darwinConfigurations.my-mac = nix-darwin.lib.darwinSystem {
      modules = [
        tesujimath-modules.darwinModules.default
        {
          tesujimath.sf-mono-font.enable = true;
        }
      ];
    };
  };
}
```

## Modules

### sf-mono-font

`tesujimath.sf-mono-font.enable` installs Apple's SF Mono font, copied from the fonts bundled with macOS Terminal.app.

The font is unfree, so allow it explicitly, e.g.

```nix
nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) [ "sf-mono-font" ];
```
