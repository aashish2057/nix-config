{
  config,
  lib,
  ...
}: let
  cfg = config.agents;

  sharedContext = ./agents/AGENTS.md;
  sharedSkills = {
    socratic-tutor = ./agents/socratic-tutor;
    testing = ./agents/testing;
  };

  mcpServers = {
    superlogical = {
      url = "https://www.superlogical.com/rex/community-mcp";
      enabled = true;
      oauth = {};
    };
  };
in {
  options.agents = {
    claude = lib.mkEnableOption "Claude Code";
    codex = lib.mkEnableOption "Codex";
  };

  config = {
    home-manager.sharedModules = [
      ({pkgs, ...}: {
        programs = {
          mcp = {
            enable = true;
            servers = mcpServers;
          };

          claude-code = lib.mkIf cfg.claude {
            enable = true;
            package = pkgs.callPackage ../../pkgs/claude-code {};
            enableMcpIntegration = true;
            context = sharedContext;
            skills = sharedSkills;
          };

          codex = lib.mkIf cfg.codex {
            enable = true;
            mutableSettings = true;
            package = pkgs.callPackage ../../pkgs/codex {};
            enableMcpIntegration = true;
            context = sharedContext;
            skills = sharedSkills;
            settings.check_for_update_on_startup = false;
          };
        };
      })
    ];
  };
}
