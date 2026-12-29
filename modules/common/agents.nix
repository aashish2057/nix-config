{
  config,
  lib,
  ...
}: let
  cfg = config.agents;

  sharedContext = ./agents/AGENTS.md;
  sharedAgentConfig = {
    enable = true;
    mutableSettings = true;
    enableMcpIntegration = true;
    skills = {
      socratic-tutor = ./agents/socratic-tutor;
      testing = ./agents/testing;
    };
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
    antigravity = lib.mkEnableOption "Antigravity CLI";
    codex = lib.mkEnableOption "Codex";
    pi = lib.mkEnableOption "Pi Coding Agent";
  };

  config = lib.mkIf (cfg.antigravity || cfg.codex || cfg.pi) {
    home-manager.sharedModules = [
      ({
        config,
        lib,
        pkgs,
        ...
      }: let
        piDir = config.programs.pi-coding-agent.configDir;
        liveAgentFile = name:
          config.lib.file.mkOutOfStoreSymlink
          "${config.home.homeDirectory}/Dev/nix-config/modules/common/agents/${name}";
      in {
        home = {
          sessionVariables.AGY_CLI_DISABLE_AUTO_UPDATE = lib.mkIf cfg.antigravity "true";

          file = lib.mkIf cfg.pi (lib.mapAttrs' (name: _:
              lib.nameValuePair "${piDir}/skills/${name}" {
                source = liveAgentFile name;
              })
            sharedAgentConfig.skills);

          activation.piMcp = lib.mkIf cfg.pi (lib.hm.dag.entryAfter ["linkGeneration"] (
            lib.hm.generators.mkImpureConfigMerger {
              inherit pkgs;
              format = "json";
              empty = "{}";
              mode = "600";
              path = "${piDir}/mcp.json";
              jqOperation = "$dynamic | .mcpServers = ($static.mcpServers + (.mcpServers // {}))";
              staticSettings = (pkgs.formats.json {}).generate "pi-mcp.json" {
                mcpServers = lib.mapAttrs (_: server: removeAttrs server ["oauth"]) mcpServers;
              };
            }
          ));
        };

        programs = {
          mcp = {
            enable = true;
            servers = mcpServers;
          };

          antigravity-cli = lib.mkIf cfg.antigravity (sharedAgentConfig
            // {
              package = pkgs.callPackage ../../pkgs/antigravity-cli {};
              context.GEMINI = sharedContext;
            });

          codex = lib.mkIf cfg.codex (sharedAgentConfig
            // {
              package = pkgs.callPackage ../../pkgs/codex {};
              context = sharedContext;
              settings.check_for_update_on_startup = false;
            });

          pi-coding-agent = lib.mkIf cfg.pi {
            enable = true;
            mutableSettings = true;
            package = pkgs.callPackage ../../pkgs/pi-coding-agent {};
            context = liveAgentFile "AGENTS.md";
          };
        };
      })
    ];
  };
}
