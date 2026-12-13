{
  flake.lib.commonAliases = {
    ff = "fastfetch";
    g = "git";
    c = "clear";
    vi = "nvim";
    os = "nh os switch -a";
    ou = "nh os switch -u -a";
    clock = "tty-clock -c -C 4 -D -B";
    cat = "bat";
    ls = "eza --icons=always";
    start-server-dev = ''VBoxManage startvm "server" --type headless'';
  };
}
