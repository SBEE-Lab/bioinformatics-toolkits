{ lib, pkgs, ... }:
{
  settings = {
    tree-root-file = "flake.nix";
    excludes = [
      "*.lock"
      ".gitignore"
      "**/.direnv/**"
    ];
    formatter = {
      deadnix = {
        command = lib.getExe pkgs.deadnix;
        options = [ "--edit" ];
        includes = [ "*.nix" ];
      };
      nixfmt = {
        command = lib.getExe pkgs.nixfmt;
        includes = [ "*.nix" ];
      };
      ruff-check = {
        command = lib.getExe pkgs.ruff;
        options = [
          "check"
          "--fix"
        ];
        includes = [
          "*.py"
          "*.pyi"
        ];
      };
      ruff-format = {
        command = lib.getExe pkgs.ruff;
        options = [ "format" ];
        includes = [
          "*.py"
          "*.pyi"
        ];
      };
      shellcheck = {
        command = lib.getExe pkgs.shellcheck;
        includes = [
          "*.sh"
          "*.bash"
          "*.envrc"
          "*.envrc.*"
        ];
      };
      statix = {
        command = lib.getExe (
          pkgs.writeShellApplication {
            name = "statix-fix";
            runtimeInputs = [ pkgs.statix ];
            text = ''
              for file in "$@"; do
                statix fix "$file"
              done
            '';
          }
        );
        includes = [ "*.nix" ];
      };
    };
  };
}
