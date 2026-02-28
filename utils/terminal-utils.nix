{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    tree
    vim
    file
    upx
    git
    lazygit
    delta
    license-generator
    git-ignore
    gitleaks
    git-secrets
    pass-git-helper
    just
    xh
    neovim
    git
    starship
    eza
    ripgrep
    ugrep
    tmux
    process-compose
    # mcfly # terminal history
    progress
    noti
    topgrade
    rewrk
    wrk2
    procs
    tealdeer
    # skim #fzf better alternative in rust
    monolith
    aria2
    # macchina #neofetch alternative in rust
    sd
    ouch
    duf
    dust
    fd
    jq
    gh
    trash-cli
    zoxide
    tokei
    fzf
    bat
    hexyl
    mdcat
    pandoc
    lsd
    lsof
    gping
    viu
    tre-command
    yazi
    chafa

    cmatrix
    pipes-rs
    rsclock
    cava
    figlet

    zip
    unzip
    p7zip
  ];
}
