{ config, ... }: {
  programs.zk = {
    enable = true;
    settings = {

    #note
    note.language = "en";
    note.default-title = "Untitled";
    note.filename = "{{id}}-{{slug title}}";
    note.extension = "md";
    note.template = "default.md";
    note.id-charset = "alphanum";
    note.id-length = 4;
    note.id-case = "lower";

    # extra
    extra.author = "Juha";

    # tool
    tool.editor = "nvim";
    tool.fzf-preview = "bat -p --color always {-1}";
    tool.fzf-options = "--height 41% --border";
    tool.pager = "less -FIRX";
    tool.fzf-bind-new = "ctrl-e";


    # groups for different note types
    group.journal.paths = ["Journal"];
    group.journal.note.template = "daily.md";
    group.journal.note.filename = "{{format-date now '%Y-%m-%d'}}";
    
    # aliases
    alias.lucky = "zk list --quiet --format full --sort random --limit 1";
    alias.rm = "zk list --interactive --quiet --format \"{{abs-path}}\" --delimiter0 $@ | xargs -0 rm -vf --";
    };
  };
}
