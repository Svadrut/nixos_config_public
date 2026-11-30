{ inputs, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    awscli2
    btop
    bun
    fzf
    gcc
    gh
    git
    gnumake
    nil
    nixfmt
    nodejs_22
    python3
    inputs.rex.packages.${pkgs.stdenv.hostPlatform.system}.default
    ripgrep
    wget
  ];
}
