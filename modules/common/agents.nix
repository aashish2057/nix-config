{
  config,
  lib,
  ...
}: let
  cfg = config.agents;

  sharedContext = ./agents/AGENTS.md;
  sharedSkills = {
    review = ./agents/review;
    socratic-tutor = ./agents/socratic-tutor;
    testing = ./agents/testing;
  };

  rule = action: resource: effect: {inherit action resource effect;};

  opencodeSettings = {
    permissions = [
      (rule "external_directory" "$HOME/Dev/**" "allow")
      (rule "websearch" "*" "allow")
    ];
    update = "disable";
  };

  mcpServers = {
    superlogical = {
      url = "https://www.superlogical.com/rex/community-mcp";
      enabled = true;
      oauth = {};
    };
  };

  oauthFieldNames = {
    clientId = "client_id";
    clientSecret = "client_secret";
    callbackPort = "callback_port";
    redirectUri = "redirect_uri";
  };
  opencodeMcpServers = lib.mapAttrs (_: server:
    {
      type = "remote";
      inherit (server) url;
    }
    // lib.optionalAttrs (!server.enabled) {
      disabled = true;
    }
    // lib.optionalAttrs (server.oauth != {}) {
      oauth = lib.mapAttrs' (name: lib.nameValuePair (oauthFieldNames.${name} or name)) server.oauth;
    })
  mcpServers;
in {
  options.agents = {
    opencode = lib.mkOption {
      type = lib.types.bool;
      default = true;
      description = "Whether to enable OpenCode.";
    };

    claude = lib.mkEnableOption "Claude Code";
    codex = lib.mkEnableOption "Codex";
    grok = lib.mkEnableOption "Grok Build";
  };

  config = {
    home-manager.sharedModules = [
      ({pkgs, ...}: {
        programs = {
          mcp = {
            enable = true;
            servers = mcpServers;
          };

          opencode = lib.mkIf cfg.opencode {
            enable = true;
            package = pkgs.callPackage ../../pkgs/opencode {};
            context = sharedContext;
            skills = sharedSkills;
            cli.theme.name = "ayu";
            settings =
              opencodeSettings
              // lib.optionalAttrs (opencodeMcpServers != {}) {
                mcp.servers = opencodeMcpServers;
              };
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

        home.packages = lib.optionals cfg.grok [pkgs.grok-build];
      })
    ];
  };
}
