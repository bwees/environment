{ config, lib, ... }:

{
  options.apps.claude.enable = lib.mkEnableOption "Claude Code config";

  config = lib.mkIf config.apps.claude.enable {
    dotfiles.links = {
      ".claude/CLAUDE.md" = "claude/CLAUDE.md";
      ".claude/settings.json" = "claude/settings.json";
    };
  };
}
