{ config, lib, pkgs, ... }:

let inherit (import ../../options.nix) flakeDir flakePrev 
	     hostname flakeBackup theShell; in
lib.mkIf (theShell == "bash") {
  # Configure Bash
  programs.bash = {
    enable = true;
    enableCompletion = true;
    profileExtra = ''
      #if [ -z "$DISPLAY" ] && [ "$XDG_VTNR" = 1 ]; then
      #  exec Hyprland
      #fi
    '';
    sessionVariables = {
      FLAKEBACKUP = "${flakeBackup}";
      FLAKEPREV = "${flakePrev}";

    };
    shellAliases = {
      flake-rebuild="nh os switch --hostname ${hostname}";
      flake-update="nh os switch --hostname ${hostname} --update";
      gcCleanup="nix-collect-garbage --delete-old && sudo nix-collect-garbage -d && sudo /run/current-system/bin/switch-to-configuration boot";
      ls="lsd";
      ll="lsd -l";
      la="lsd -a";
      lal="lsd -al";
      pw="~/.scripts/pass.sh";
      rebuild="sudo nixos-rebuild switch --show-trace -L -v --flake .";
      ssh="kitty +kitten ssh";
      v="nvim";
      vi="nvim";
      vim="nvim";
      neovim="nvim";
      cat="bat -p";
      cd="z";
      ".."="z ..";
      k="kubectl";
      zk="zk edit --interactive";
      zkn="command zk new";
      zkj="cd /home/example/notes/Journal && command zk new";

    };
    initExtra = ''
      export HISTTIMEFORMAT="%d/%m/%y %T "
      eval `keychain --eval --agents ssh ox_id_rsa github`
      export EDITOR="nvim"
      export ZK_NOTEBOOK_DIR="/home/example/notes"
      export _ZO_DOCTOR=0
      export RESTIC_REPOSITORY="s3:https://minio.int.example.fi:9000/restic"
      export AWS_ACCESS_KEY_ID="$(cat /run/secrets/minio_backup_key)"
      export AWS_SECRET_ACCESS_KEY="$(cat /run/secrets/minio_backup_secret)"
      eval "$(zoxide init bash)"

      # zk helper functions
      # Search notes by content
      zks() {
        command zk list --match "$*"
      }
      
      # List recent notes
      zkr() {
        command zk list --sort modified- --limit 10
      }

    ''
    ;
  };
}
