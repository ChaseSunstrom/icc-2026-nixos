{ pkgs, ... }:

{

  services.nginx = {
    enable = true;
    virtualHosts."localhost".root =
      pkgs.writeTextDir "index.html" "<h1>Hello Iowa Code Camp from Nixos!</h1>";
  };

}
