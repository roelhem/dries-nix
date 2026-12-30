# The shell (zsh, the default on macOS).
{ pkgs, settings, ... }:

{
  # Handy command line tools.
  home.packages = [
    pkgs.ripgrep # `rg`: search through files, fast.
    pkgs.fd # `fd`: find files by name, simpler than `find`.
  ];

  # Tools installed outside Nix in ~/.local/bin, such as `claude`.
  home.sessionPath = [ "$HOME/.local/bin" ];

  # Let `gh` use Yielder's GitHub Enterprise by default.
  home.sessionVariables.GH_HOST = "yielder.ghe.com";

  # `fzf`: fuzzy search. Ctrl+R searches your history, Ctrl+T finds files.
  programs.fzf = {
    enable = true;
    enableZshIntegration = true;
  };

  # `bat`: like `cat`, with syntax highlighting and line numbers.
  programs.bat.enable = true;

  # `eza`: a clearer `ls`. Also adds `ll` (details), `la` (hidden files) and
  # `lt` (tree).
  programs.eza = {
    enable = true;
    enableZshIntegration = true;
    git = true; # Show the git status of files in `ll`.
  };

  # `z <part of a folder name>`: jump to a folder you visited before.
  programs.zoxide = {
    enable = true;
    enableZshIntegration = true;
  };

  # Starship: a prompt that shows the git branch, .NET/Node version and more.
  programs.starship = {
    enable = true;
    enableZshIntegration = true;
    settings = {
      # Show the active Azure subscription (hidden by default).
      azure.disabled = false;
    };
  };

  # Let home-manager manage ~/.zshrc. This is needed so that the environment
  # variables and tools (direnv, ...) from this configuration get loaded in
  # your terminal. Put your own shell settings here, not in ~/.zshrc directly,
  # because home-manager overwrites that file.
  programs.zsh = {
    enable = true;

    # Suggest commands from your history while typing (accept with →).
    autosuggestion.enable = true;

    # Color commands while typing (red = command not found).
    syntaxHighlighting.enable = true;

    # Short names for commands you use a lot.
    shellAliases = {
      # Apply this configuration after changing it.
      switch = "sudo darwin-rebuild switch --flake ${settings.configDirectory}";
    };
  };
}
