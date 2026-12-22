{
  xdg.configFile."tridactyl/tridactylrc".text = ''
    " Command-line completions
    bind --mode=ex <C-j> ex.next_completion
    bind --mode=ex <C-k> ex.prev_completion
    bind --mode=ex <C-n> ex.next_completion
    bind --mode=ex <C-p> ex.prev_completion
  '';
}
