{
  description = "Vitesse Neovim colorscheme development environment";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }: 
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
      in {
        devShells.default = pkgs.mkShell {
          packages = [
            pkgs.git
            pkgs.neovim
            pkgs.selene
            pkgs.stylua
            pkgs.lua-language-server
          ];
        };
      }
    );
}
