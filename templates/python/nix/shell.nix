{
  pkgs,
  formatter,
  bio,
}:
{
  default = pkgs.mkShellNoCC {
    packages = [
      formatter
      (pkgs.python3.withPackages (
        ps:
        # nixpkgs Python packages, such as numpy
        (with ps; [ ])
        # bioinformatics-toolkits Python packages, such as pydna
        ++ (with bio; [ ])
      ))
    ];
  };
}
