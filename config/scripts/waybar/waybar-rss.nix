{ pkgs }:

pkgs.writers.writePython3Bin "waybar-rss" {
  libraries = [ pkgs.python3Packages.feedparser ];
} (builtins.readFile ./waybar-rss.py)
