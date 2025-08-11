{ config, pkgs, ... }:

let
  plugins = pkgs.vimPlugins;
  theme = config.colorScheme.palette;
in {
  #imports = [ ./plugins ];
  programs.nixvim = {
    enable = true;
    colorschemes.catppuccin.enable = true;
    globals.mapleader = " "; # Sets the leader key to space
    
    options = {
      clipboard="unnamedplus";
      number = true;         # Show line numbers
      relativenumber = true; # Show relative line numbers
      shiftwidth = 2;        # Tab width should be 2
      softtabstop = 2;
      smartindent = true;
      wrap = false;
      swapfile = false;
      backup = false;
      hlsearch = false;
      incsearch = true;
      termguicolors = true;
      scrolloff = 8;
      updatetime = 50;
      timeoutlen = 50;
    };
    plugins = {
      barbecue.enable = true;
      gitsigns.enable = true;
      telescope = {
	enable = true;
	keymaps = {
          "<leader>ff" = {
            action = "find_files";
            desc = "Find files";
          };
          "<leader>fg" = {
            action = "live_grep";
            desc = "Grep files";
            };
          };
        };
      indent-blankline.enable = true;
      nvim-colorizer.enable = true;
      nvim-autopairs.enable = true;
      nix.enable = true;
      comment-nvim.enable = true;
      lualine = {
        enable = true;
      };
      startup = { 
	enable = true;
	theme = "dashboard";
      };
      lsp = {
	enable = true;
	servers = {
	  tsserver.enable = true;
	  lua-ls.enable = true;
	  bashls.enable = true;
	  rust-analyzer = {
	    enable = true;
	    installRustc = true;
	    installCargo = true;
	  };
	  nixd.enable = true;
	  html.enable = true;
	  ccls.enable = true;
	  cmake.enable = true;
	  csharp-ls.enable = true;
	  cssls.enable = true;
	  gopls.enable = true;
	  jsonls.enable = true;
	  pyright.enable = true;
	  tailwindcss.enable = true;
	};
      };
      lsp-lines.enable = true;
      treesitter = {
	enable = true;
	nixGrammars = true;
      };
      nvim-cmp = {
	enable = true;
	autoEnableSources = true;
	sources = [
	  { name = "nvim_lsp"; }
	  { name = "path"; }
	  { name = "buffer"; }
	];
	mapping = {
	  "<CR>" = "cmp.mapping.confirm({ select = true })";
	  "<Tab>" = {
	    action = ''cmp.mapping.select_next_item()'';
	    modes = [ "i" "s" ];
	  };
	};
      };
      which-key = {
        enable = true;
        registrations = {
          "<leader>f" = "Find";
          "<leader>g" = "+git";
          "<leader>s" = "+search";
          "<leader>w" = "+windows";
          "<leader>x" = "+diagnostics/quickfix";
        };
     };

     neo-tree = {
       enable = true;
       closeIfLastWindow = true;
       window = { 
       position = "current"; 
     };
    };
  };
    extraPlugins = [ plugins.telescope-file-browser-nvim ];

    # FOR NEOVIDE
    extraConfigLua = '' 
    '';

    extraConfigVim = ''
      set noshowmode
      inoremap jj <ESC>
    '';

    keymaps = [

      # globals

      {
        mode = ["i" "n"];
        action = "<cmd>noh<CR><esc>";
        key = "<esc>";
        options = {
        silent = true;
        };
      }
      # Telescope
       {
         mode = "n";
         key = "<space>fb";
         action = ":Telescope file_browser<CR>";
         options.desc = "Telescope";
         options.noremap = true;
       }
      # Next buffer (closes current)
      {
        key = "<Tab>";
        action = ":bnext<CR>";
        options.silent = false;
      }
      {
        key = "<S-Tab>";
        action = ":bprev<CR>";
        options.silent = false;
      }
      # Neotree
        {
        mode = "n";
        key = "<leader>e";
        action = "<cmd>Neotree toggle<cr>";
        options.desc = "Neotree";
        options.silent = true;
        }
    ];
  };
}
