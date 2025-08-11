{ pkgs, config, lib, ... }:

let
  palette = config.colorScheme.palette;
  betterTransition = "all 0.3s cubic-bezier(.55,-0.68,.48,1.682)";
  inherit (import ../../options.nix) slickbar bar-number simplebar clock24h;
in with lib; {
  # Configure & Theme Waybar
  programs.waybar = {
    enable = true;
    package = pkgs.waybar;
    settings = [{
    layer = "top";
    position = "top";
    mod = "dock";
    passthrough = false;
    exclusive = true;
    output = "HDMI-A-1";
    modules-left = ["clock" "custom/weather" "hyprland/workspaces"];
    modules-center = ["hyprland/window"];
    modules-right = ["custom/gitlab" "network" "custom/vpn" "bluetooth" "custom/disk_root" "pulseaudio" "pulseaudio#microphone" "custom/exit" "idle_inhibitor" "custom/notification" "tray"];
    "hyprland/workspaces" = {
        format = if bar-number == true then "{name}" else "{icon}";
       # format = "{icon}";
      	format-icons = {
          default = " ";
          active = " ";
          urgent = " ";
      	};
        on-scroll-up = "hyprctl dispatch workspace e+1";
        on-scroll-down = "hyprctl dispatch workspace e-1";
        disable-scroll = false;
        all-outputs = false;
        on-click = "activate";
        persistent-workspaces = {
#            "LEFT" = "DP-2";
#            "RIGHT" = "DP-1";
            "1" = "HDMI-A-1";
            "2" = "HDMI-A-1";
            "3" = "HDMI-A-1";
            "4" = "HDMI-A-1";
            "5" = "HDMI-A-1";
            "6" = "HDMI-A-1";
            "7" = "HDMI-A-1";
            "8" = "HDMI-A-1";
            "9" = "HDMI-A-1";
            "10" = "HDMI-A-1";
            "11" = "HDMI-A-1";
            "12" = "HDMI-A-1";
            "13" = "HDMI-A-1";
            "14" = "HDMI-A-1";
            "15" = "HDMI-A-1";
            "16" = "DP-2";
            "17" = "DP-1";
        };
    };
      "clock" = {
	format = " {:%H:%M %d.%m}";
      	tooltip = true;
	tooltip-format = "<big>{:%A, %d.%B %Y }</big><tt><small>{calendar}</small></tt>";
      };
      "hyprland/window" = {
      	max-length = 25;
      	separate-outputs = false;
      };
      "memory" = {
      	interval = 5;
      	format = " {}%";
        tooltip = true;
      };
      "cpu" = {
      	interval = 5;
      	format = " {usage:2}%";
        tooltip = true;
      };
      "disk" = {
        format = " {free}";
        tooltip = true;
      };
      "network" = {
        format-icons = ["󰤯" "󰤟" "󰤢" "󰤥" "󰤨"];
        format-ethernet = " {bandwidthDownOctets}";
        format-wifi = "{icon} {signalStrength}%";
        format-disconnected = "󰤮";
        tooltip = false;
      };
        "custom/exit" = {
        tooltip = false;
        format = "";
        on-click = "sleep 0.1 && wlogout";
      };
        "custom/gitlab" = {
        exec = "waybar-rss http://gitlab.lan/dashboard/projects.atom?feed_token=ROTATE_THIS_TOKEN";
        interval = 600;
        format = "GitLab Events: {}";
      };
      "idle_inhibitor" = {
        format = "{icon}";
        format-icons = {
            activated = "";
            deactivated = "";
        };
        tooltip = "true";
      };
      "custom/notification" = {
        tooltip = false;
        format = "{icon} {}";
        format-icons = {
          notification = "<span foreground='red'><sup></sup></span>";
          none = "";
          dnd-notification = "<span foreground='red'><sup></sup></span>";
          dnd-none = "";
          inhibited-notification = "<span foreground='red'><sup></sup></span>";
          inhibited-none = "";
          dnd-inhibited-notification = "<span foreground='red'><sup></sup></span>";
          dnd-inhibited-none = "";
       	};
        return-type = "json";
        exec-if = "which swaync-client";
        exec = "swaync-client -swb";
        on-click = "sleep 0.1 && task-waybar";
        escape = true;
      };
      "tray" = {
        spacing = 12;
      };
    "pulseaudio" = {
        format = "{icon} {volume}%";
        tooltip = false;
        format-muted = " Muted";
        on-click = "pamixer -t";
        on-scroll-up = "pamixer -i 5";
        on-scroll-down = "pamixer -d 5";
        scroll-step = 5;
        format-icons = {
            headphone = "";
            hands-free = "";
            headset = "";
            phone = "";
            portable = "";
            car = "";
            default = ["" "" ""];
          };
    };
    "pulseaudio#microphone" = {
        format = "{format_source}";
        format-source = " {volume}%";
        format-source-muted = " Muted";
        on-click = "pamixer -t";
        on-scroll-up = "pamixer --default-source -i 5";
        on-scroll-down = "pamixer --default-source -d 5";
        scroll-step = 5;
    };
      "custom/themeselector" = {
        tooltip = false;
        format = "";
        on-click = "sleep 0.1 && theme-selector";
      };
      "custom/startmenu" = {
        tooltip = false;
        format = " ";
        # exec = "rofi -show drun";
        on-click = "sleep 0.1 && rofi-launcher";
      };
      "custom/hyprbindings" = {
        tooltip = false;
        format = " Bindings";
        on-click = "sleep 0.1 && list-hypr-bindings";
      };
      "battery" = {
        states = {
          warning = 30;
          critical = 15;
        };
        format = "{icon} {capacity}%";
        format-charging = "󰂄 {capacity}%";
        format-plugged = "󱘖 {capacity}%";
        format-icons = ["󰁺" "󰁻" "󰁼" "󰁽" "󰁾" "󰁿" "󰂀" "󰂁" "󰂂" "󰁹"];
        on-click = "";
        tooltip = false;
      };
    }];
    style = concatStrings [''
      * {
	font-size: 16px;
	font-family: JetBrainsMono Nerd Font, Font Awesome, sans-serif;
    	font-weight: bold;
      }
      window#waybar {
	  background-color: rgba(26,27,38,0);
	  border-bottom: 1px solid rgba(26,27,38,0);
	  border-radius: 0px;
	  color: #${palette.base0F};
      }
      #workspaces {
	  color: #${palette.base00};
          background: transparent;   
	  margin: 4px;
	  border-radius: 0px;
	  border: 0px;
	  font-style: normal;
      }
      #workspaces button {
	  color: #${palette.base03};
          background: #${palette.base00};   
	  margin: 4px 3px;
	  opacity: 1;
	  border: 0px;
	  border-radius: 15px;
	  transition: ${betterTransition};
      }
      #workspaces button.active {
	  color: #${palette.base08};
	  border-radius: 0px;
	  margin: 4px 3px;
	  opacity: 1.0;
	  border: 0px;
	  transition: ${betterTransition};
      }
      #workspaces button:hover {
	  color: #${palette.base05};
	  border: 0px;
	  border-radius: 15px;
	  transition: ${betterTransition};
      }
      @keyframes gradient_horizontal {
	0% {
	  background-position: 0% 50%;
	}
	50% {
	  background-position: 100% 50%;
	}
	100% {
	  background-position: 0% 50%;
	}
      }
      @keyframes swiping {
        0% {
	  background-position: 0% 200%;
	}
	100% {
	  background-position: 200% 200%;
	}
      }
      tooltip {
	background: #${palette.base00};
	border: 1px solid #${palette.base0E};
	border-radius: 10px;
      }
      tooltip label {
	color: #${palette.base07};
      }
      #window {
	  color: #${palette.base03};
	  background: #${palette.base00};
	  margin: 6px 4px;
	  border-radius: 15px;
	  padding: 0px 10px;
      }
      #memory {
   	color: #${palette.base0F};
	  background: #${palette.base00};
	  margin: 6px 4px;
	  padding: 0px 10px;
	  border-radius: 15px;
      }
      #clock {
    	color: #${palette.base0B};
	${if slickbar == true then ''
	  background: #${palette.base00};
	  border-radius: 15px 50px 15px 50px;
	  margin: 5px;
	  padding: 2px 20px;
	'' else if simplebar == true then ''
	  background: #${palette.base00};
	  margin: 6px 4px;
	  padding: 0px 10px;
	  border-radius: 15px;
	'' else ''
	  background: #${palette.base01};
	  margin: 4px;
	  padding: 2px 10px;
	  border-radius: 10px;
	''}
      }
      #cpu {
    	color: #${palette.base07};
	${if slickbar == true then ''
	  background: #${palette.base00};
	  border-radius: 50px 15px 50px 15px;
	  margin: 5px;
	  padding: 2px 20px;
	'' else if simplebar == true then ''
	  background: #${palette.base00};
	  margin: 6px 4px;
	  padding: 0px 10px;
	  border-radius: 15px;
	'' else ''
	  background: #${palette.base01};
	  margin: 4px;
	  padding: 2px 10px;
	  border-radius: 10px;
	''}
      }
      #disk {
    	color: #${palette.base03};
	${if slickbar == true then ''
	  background: #${palette.base00};
	  border-radius: 15px 50px 15px 50px;
	  margin: 5px;
	  padding: 2px 20px;
	'' else if simplebar == true then ''
	  background: #${palette.base00};
	  margin: 6px 4px;
	  padding: 0px 10px;
	  border-radius: 15px;
	'' else ''
	  background: #${palette.base01};
	  margin: 4px;
	  padding: 2px 10px;
	  border-radius: 10px;
	''}
      }
      #battery {
    	color: #${palette.base08};
	${if slickbar == true then ''
	  background: #${palette.base00};
	  border-radius: 15px 50px 15px 50px;
	  margin: 5px;
	  padding: 2px 20px;
	'' else if simplebar == true then ''
	  background: #${palette.base00};
	  margin: 6px 4px;
	  padding: 0px 10px;
	  border-radius: 15px;
	'' else ''
	  background: #${palette.base01};
	  margin: 4px;
	  padding: 2px 10px;
	  border-radius: 10px;
	''}
      }
      #network {
    	color: #${palette.base09};
	  background: #${palette.base00};
	  margin: 6px 4px;
	  padding: 0px 10px;
	  border-radius: 15px;
      }
      #custom-hyprbindings {
    	color: #${palette.base0E};
	  background: #${palette.base00};
	  margin: 6px 4px;
	  padding: 0px 10px;
	  border-radius: 15px;
      }
      #tray {
    	color: #${palette.base05};
	  background: #${palette.base00};
	  margin: 6px 4px;
	  padding: 0px 10px;
	  border-radius: 15px;
      }
      #pulseaudio {
    	color: #${palette.base0D};
	  background: #${palette.base00};
	  margin: 6px 4px;
	  padding: 0px 10px;
	  border-radius: 15px;
      }
      #custom-notification {
    	color: #${palette.base0C};
	  background: #${palette.base00};
	  margin: 6px 4px;
	  padding: 0px 10px;
	  border-radius: 15px;
      }
      #custom-themeselector {
    	color: #${palette.base0D};
	  background: #${palette.base00};
	  margin: 6px 4px 6px 0px;
	  padding: 0px 10px 0px 5px;
	  border-radius: 0px 15px 15px 0px;
      }
      #custom-startmenu {
    	color: #${palette.base03};
	  background: #${palette.base00};
	  margin: 6px 4px;
	  padding: 0px 8px 0px 10px;
	  border-radius: 15px;
    }
      #idle_inhibitor {
    	color: #${palette.base09};
	  background: #${palette.base00};
	  margin: 6px 0px;
	  padding: 0px 14px;
	  border-radius: 0px;
      }
      #custom-exit {
    	color: #${palette.base0E};
	  background: #${palette.base00};
	  margin: 6px 0px 6px 4px;
	  padding: 0px 5px 0px 10px;
	  border-radius: 15px 0px 0px 15px;
      } 
      #custom-gitlab {
    	color: #${palette.base0E};
	  background: #${palette.base00};
	  margin: 6px 0px 6px 4px;
	  padding: 0px 5px 0px 10px;
	  border-radius: 15px 0px 0px 15px;
      }''
    ];
  };
}
