{ config, pkgs, ... }:

let
tex = pkgs.texliveFull;
in
{
home.packages = [
tex
];

home.file = {
  "texmf/tex/latex/druzz/druzz-hw.cls".source =
    config.lib.file.mkOutOfStoreSymlink
      "/home/andreas/Code/personal/nix/home/andreas/latex/classes/druzz-hw.cls";

  "texmf/tex/latex/druzz/druzz.sty".source =
    config.lib.file.mkOutOfStoreSymlink
      "/home/andreas/Code/personal/nix/home/andreas/latex/packages/druzz.sty";
};
}
