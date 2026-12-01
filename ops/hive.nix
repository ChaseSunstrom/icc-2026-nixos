# A Colmena "hive": one file describes a whole fleet.
#   colmena apply          # build everything, push it, switch every host
#   colmena apply --on web # just one host
{
  meta.nixpkgs = import <nixpkgs> { };

  defaults = { ... }: {
    imports = [ ../git/nginx-fetchgit.nix ];
    services.openssh.enable = true;
  };

  web = { ... }: {
    deployment.targetHost = "web.example.com";
  };

  web2 = { ... }: {
    deployment.targetHost = "web2.example.com";
  };
}
