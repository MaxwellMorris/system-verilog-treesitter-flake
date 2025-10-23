{
  description = "Tree-sitter SystemVerilog grammar (multi-platform build)";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-25.05";
  };

  outputs = { self, nixpkgs, ... }:
    let
      systems = [
        "x86_64-linux"
        "aarch64-linux"
        "x86_64-darwin"
        "aarch64-darwin"
      ];
      forAllSystems = nixpkgs.lib.genAttrs systems;
    in {
      packages = forAllSystems (system:
        let
          pkgs = import nixpkgs { inherit system; };
        in {
          default = pkgs.tree-sitter.buildGrammar {
            pname = "tree-sitter-systemverilog";
            version = "0.3.1";

            src = pkgs.fetchFromGitHub {
              owner = "gmlarumbe";
              repo = "tree-sitter-systemverilog";
              rev = "v0.3.1";
              sha256 = "sha256-wzsjHDn6ZdGfOlufARurxCTwT8HqMvyfsnIIpXzRUYs=";
            };

            language = "systemverilog";

            meta = with pkgs.lib; {
              description = "Tree-sitter grammar for SystemVerilog (IEEE 1800)";
              homepage = "https://github.com/gmlarumbe/tree-sitter-systemverilog";
              license = licenses.mit;
              maintainers = [ maintainers.exampleMaintainer ];
            };
          };
        }
      );

      defaultPackage = forAllSystems (system: self.packages.${system}.default);
    };
}

