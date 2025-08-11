{ config, ... }: {
  programs.atuin = {
    enable = true;
    settings = {
      sync_address = "http://docker.int.example.fi:8888";
      inline_height = 0;
      style="auto";
    };
  };
}
