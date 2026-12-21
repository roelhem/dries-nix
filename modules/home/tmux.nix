# tmux: meerdere terminalsessies in één venster, die blijven draaien als je het
# venster sluit. Start met `tmux new -s <naam>`, loskoppelen met Ctrl-b d,
# terugkeren met `tmux a -t <naam>`.
{ pkgs, ... }:

{
  programs.tmux = {
    enable = true;
    mouse = true; # Scrollen en panes kiezen met de muis.
    escapeTime = 10; # Geen vertraging op Esc (Claude onderbreken met Esc).
    historyLimit = 50000; # Lange output terug kunnen scrollen.
    baseIndex = 1; # Vensters nummeren vanaf 1.
    terminal = "tmux-256color";
    extraConfig = ''
      set -g focus-events on
      # Shift+Enter (nieuwe regel in Claude) en kleuren doorgeven aan Ghostty.
      set -g extended-keys on
      set -as terminal-features 'xterm-ghostty:extkeys:RGB'
      # Meldingen van Claude door laten naar Ghostty.
      set -g allow-passthrough on
      # Scrollbalk naast elke pane, voor de geschiedenis in tmux.
      set -g pane-scrollbars on
      # Splitsen met | en -, in de map van de huidige pane.
      bind | split-window -h -c "#{pane_current_path}"
      bind - split-window -v -c "#{pane_current_path}"
    '';
  };
}
