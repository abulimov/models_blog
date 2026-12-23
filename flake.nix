{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";

  outputs = { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
      python = pkgs.python3;

      pythonEnv = python.withPackages(ps: []);
    in {
      devShells.${system}.default = pkgs.mkShell {
        packages = [ pkgs.hugo pkgs.vale pkgs.ghp-import pkgs.pagefind pythonEnv ];

        shellHook = ''
          # make sure the env's `python` wins over any other interpreter on PATH
          export PATH="${pythonEnv}/bin:$PATH"

          hugo version
          vale --version
        '';
      };
    };
}
