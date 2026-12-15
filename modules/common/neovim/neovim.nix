{
  pkgs,
  mnw,
  system,
  nvim-nightly,
  ...
}: {
  home-manager.sharedModules = [
    ({config, ...}: {
      imports = [
        mnw.homeManagerModules.mnw
      ];
      home.packages = [config.programs.mnw.finalPackage.devMode];
      programs.mnw = {
        enable = false;

        neovim = nvim-nightly.packages.${system}.default;

        initLua = ''
          require("config")
        '';
        aliases = ["vim"];

        extraBinPath = [
          pkgs.lua-language-server
          pkgs.stylua
          pkgs.tree-sitter
          pkgs.fd
        ];

        plugins = {
          dev.config = {
            pure = ./nvim;
            impure = "${config.home.homeDirectory}/Dev/nix-config/modules/common/neovim/nvim";
          };

          start = [
            pkgs.vimPlugins.material-nvim
            pkgs.vimPlugins.no-neck-pain-nvim
            pkgs.vimPlugins.nvim-treesitter.withAllGrammars
            (pkgs.callPackage ../../../pkgs/tree-sitter-asciidoc {})
            pkgs.vimPlugins.mini-icons
            pkgs.vimPlugins.gitsigns-nvim
            pkgs.vimPlugins.mini-statusline
            pkgs.vimPlugins.oil-nvim
            pkgs.vimPlugins.conform-nvim
            pkgs.vimPlugins.snacks-nvim
            pkgs.vimPlugins.vim-fugitive
            pkgs.vimPlugins.vim-rhubarb
            pkgs.vimPlugins.blink-cmp
            pkgs.vimPlugins.blink-pairs
            pkgs.vimPlugins.nvim-lspconfig
            pkgs.vimPlugins.fff-nvim
            pkgs.vimPlugins.noice-nvim
            pkgs.vimPlugins.hardtime-nvim
          ];
        };
      };
    })
  ];
}
