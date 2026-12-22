{
  pkgs,
  formatter,
  bio,
}:
pkgs.mkShellNoCC {
  packages = [
    formatter
  ]
  # bioinformatics-toolkits packages, such as foldseek
  ++ (with bio; [ ]);
}
