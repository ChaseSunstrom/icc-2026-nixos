# Drop-in replacement for ./nginx.nix in configuration.nix's imports.
# The module now lives in its own git repo, pinned to an exact commit.
let
  repo = builtins.fetchGit {
    url = "https://github.com/mattjmorrison/nixos-nginx-demo-module.git";
    rev = "be1887c8b0bacc650323974036620b03fa79e3e8";
  };
in
{
  imports = [ "${repo}/nginx.nix" ];
}
