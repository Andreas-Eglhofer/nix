{ pkgs, ... }:

{
  home.packages = with pkgs; [
    renode
  ];
}
