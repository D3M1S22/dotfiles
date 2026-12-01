# Zsh plugins: packages + paths. Loading is done by zsh/plugins/index.zsh.
{ pkgs, ... }: {
  home.packages = with pkgs; [
    atuin                 # Rust shell history with search
    zsh-autosuggestions   # inline suggestions
  ];

  # Stable path for the .zshrc plugin files to source from
  xdg.dataFile."zsh-plugins/zsh-autosuggestions".source = "${pkgs.zsh-autosuggestions}/share/zsh-autosuggestions";
}
