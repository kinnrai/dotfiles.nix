{
  xdg.configFile."tridactyl/tridactylrc".text = ''
    " Command-line completions
    bind --mode=ex <C-j> ex.next_completion
    bind --mode=ex <C-k> ex.prev_completion
    bind --mode=ex <C-n> ex.next_completion
    bind --mode=ex <C-p> ex.prev_completion

    " Tabs
    bind J tabnext
    bind K tabprev
    bind [b tabprev
    bind ]b tabnext
    bind <Space>, fillcmdline tab
    bind <Space>bb tab #
    bind <Space>bd tabclose

    " Find
    bind <Space><Space> fillcmdline open
    bind <Space>fb fillcmdline tab
    bind <Space>fB fillcmdline taball
    bind <Space>fm fillcmdline bmarks

    " Search
    bind <Space>sh fillcmdline help

    bind / fillcmdline find
    bind ? fillcmdline find --reverse
    bind n findnext --search-from-view
    bind N findnext --search-from-view --reverse
  '';
}
