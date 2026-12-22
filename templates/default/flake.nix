{
  description = "PROJ_NAME";

  nixConfig = {
    extra-substituters = [ "https://cache.sjanglab.org" ];
    extra-trusted-public-keys = [ "cache.sjanglab.org-1:VzE09zCt/P+zsSqRq7nyIPVoQXdADRyRsoF1x25ul1U=" ];
  };

  inputs = {
    bioinformatics-toolkits.url = "github:SBEE-Lab/bioinformatics-toolkits";
    nixpkgs.follows = "bioinformatics-toolkits/nixpkgs";
  };

  outputs =
    {
      self,
      nixpkgs,
      bioinformatics-toolkits,
    }:
    let
      systems = [
        "x86_64-linux"
        "aarch64-linux"
        "aarch64-darwin"
      ];

      inherit (nixpkgs) lib;

      eachSystem = lib.genAttrs systems;

      pkgsFor = eachSystem (system: import nixpkgs { inherit system; });

      formatter = eachSystem (system: pkgsFor.${system}.treefmt.withConfig ./nix/treefmt.nix);

      devShells = eachSystem (system: {
        default = import ./nix/devshell.nix {
          inherit (pkgsFor.${system}) pkgs;
          formatter = formatter.${system};
          bio = bioinformatics-toolkits.packages.${system};
        };
      });
    in
    {
      inherit devShells formatter;

      checks = eachSystem (system: {
        devshell-default = devShells.${system}.default;
        formatting = formatter.${system}.check self;
      });
    };
}
