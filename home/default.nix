{...}: {
  imports = [
    ./xdg.nix

    ./shell.nix
    ./languages.nix

    ./desktop/hyprland
    ./desktop/dux-shell.nix
    ./desktop/qt.nix
    ./desktop/gtk.nix

    ./gui/zen.nix
    ./gui/chromium.nix

    ./gui/communication.nix
    ./gui/ghostty.nix
    ./gui/vicinae.nix
    ./gui/files.nix
    ./gui/gaming.nix
    ./gui/media.nix
    ./gui/helium.nix
    ./gui/bitwarden.nix
    ./gui/figma.nix
    ./gui/zennotes.nix
    ./gui/herdr.nix
    ./gui/hex.nix

    ./cli/git.nix
    ./cli/ssh.nix
    ./cli/direnv.nix
    ./cli/fastfetch.nix
    ./cli/utils.nix

    ./tui/claude
    ./tui/lazygit.nix
    ./tui/btop.nix
    ./tui/herdr.nix
    ./tui/tmux
    ./tui/neovim
  ];
}
