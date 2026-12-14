{
  pkgs,
  inputs,
  ...
}: {
  imports = [
    # ./neovim
    ./git
    ./tmux.nix
    ./zsh.nix
    ./claude-code.nix
  ];

  home.packages = [
    # Build the wrapper with our own pkgs so our nixpkgs config (e.g. unfree
    # allowances) applies, instead of the neovim flake's own nixpkgs.
    (inputs.neovim.wrappers.neovim.wrap { inherit pkgs; })
  ];
}
