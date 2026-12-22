{ lib, pkgs, ... }:
{
  settings = {
    tree-root-file = "flake.nix";
    excludes = [
      "*.lock"
      "*.diff"
      "*.patch"
      "package-lock.json"
      "go.mod"
      "go.sum"
      ".gitattributes"
      ".gitignore"
      ".gitmodules"
      ".hgignore"
      ".svnignore"
      "LICENSE"
    ];

    formatter = {
      deadnix = {
        command = lib.getExe pkgs.deadnix;
        options = [ "--edit" ];
        includes = [ "*.nix" ];
      };
      keep-sorted = {
        command = lib.getExe pkgs.keep-sorted;
        includes = [ "*" ];
      };
      nixfmt = {
        command = lib.getExe pkgs.nixfmt;
        includes = [ "*.nix" ];
      };
      nu-check = {
        command = lib.getExe pkgs.nushell;
        options = [ "${../../scripts/treefmt-nu-check.nu}" ];
        includes = [ "*.nu" ];
      };
      prettier = {
        command = lib.getExe pkgs.prettier;
        options = [ "--write" ];
        stdin-options = [
          "--stdin-filepath"
          "$path"
        ];
        includes = [
          "*.md"
          "*.markdown"
        ];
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
      statix = {
        command = pkgs.writeShellScript "statix-fix" ''
          for file in "$@"; do
            ${lib.getExe pkgs.statix} fix "$file"
          done
        '';
        includes = [ "*.nix" ];
      };
    };
  };
}
