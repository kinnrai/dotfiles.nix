let
  # These lists replace Tridactyl's defaults. Match Chinese labels before generic arrows.
  next = [
    ''^[\s>›»→≫]*(下[页頁]|下一[页頁章篇封张張条條]|[后後]一[页頁])([\s:：>›»→≫]|$)''
    ''^(next|newer|neuer(e[mnrs]?)?|nächst(e[mnrs]?)?|weiter(e[mnrs]?)?|suivante?s?|prochaine?s?|successiv[oaie]|seguent[ei]|avanti|siguientes?|próxim[oa]s?)\b''
    "›|>"
    "»"
    "^[→≫]$"
    "more"
  ];
  prev = [
    ''^[\s<‹«←≪]*(上[页頁]|上一[页頁章篇封张張条條]|前一[页頁])([\s:：<‹«←≪]|$)''
    ''^(prev(ious)?|older|vorherig(e[mnrs]?)?|älter(e[mnrs]?)?|zurück|précédente?s?|precedent[ei]|indietro|anterior(es)?|atrás)\b''
    "‹|<"
    "«"
    "^[←≪]$"
  ];
in
{
  xdg.configFile."tridactyl/tridactylrc".text = ''
    set followpagepatterns.next ${builtins.toJSON next}
    set followpagepatterns.prev ${builtins.toJSON prev}
  '';
}
