{ pkgs, ... }:

{
  home.packages = with pkgs; [

    # Utils
    starship
    bat
    tmux
    direnv
    zoxide
    tree-sitter
    rclone
    # rclone-ui
    lazydocker
    imagemagick
    render-cli
    railway
    kubectl

    # Finder
    fzf
    fd
    ripgrep

    # Editor
    neovim

    # File manager
    yazi
    nnn

    # System/Disk
    fastfetch
    htop
    btop
    dua

    # Git
    github-cli
    gh-dash
    forgejo-cli
    gitlab
    lazygit
    delta

    # Termianal Emulator
    alacritty
    # alacritty-graphics
    # ghostty
    foot

    # Image Preview
    imv

    # Sound/Audio
    kew
    
    # Learn
    bootdev-cli
  ];
}
