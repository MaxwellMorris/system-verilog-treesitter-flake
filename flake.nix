{
  description = "Tree-sitter SystemVerilog grammar (standalone build)";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-25.05";
  };

  outputs = { self, nixpkgs }: let
    system = "aarch64-darwin"; # or aarch64-darwin etc.
    pkgs = import nixpkgs { inherit system; };
  in {
    packages.${system}.tree-sitter-systemverilog = pkgs.tree-sitter.buildGrammar {
      pname = "tree-sitter-systemverilog";
      version = "0.3.1";

      src = pkgs.fetchFromGitHub {
        owner = "gmlarumbe";
        repo = "tree-sitter-systemverilog";
        rev = "v0.3.1";
        sha256 = "sha256-wzsjHDn6ZdGfOlufARurxCTwT8HqMvyfsnIIpXzRUYs="; # replace
      };

      language = "systemverilog";

      meta = with pkgs.lib; {
        description = "Tree-sitter grammar for SystemVerilog (IEEE 1800)";
        homepage = "https://github.com/gmlarumbe/tree-sitter-systemverilog";
        license = licenses.mit;
        maintainers = [ maintainers.exampleMaintainer ];
      };
    };

    # For convenience: `nix run` will open a shell with it
    apps.${system}.default = {
      type = "app";
      program = "${self.packages.${system}.tree-sitter-systemverilog}/bin/tree-sitter";
    };

    defaultPackage.${system} = self.packages.${system}.tree-sitter-systemverilog;
  };
}

