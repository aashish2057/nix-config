{
  lib,
  fetchFromGitHub,
  tree-sitter,
  neovimUtils,
  symlinkJoin,
}: let
  version = "0-unstable-2026-10-27";

  src = fetchFromGitHub {
    owner = "cathaysia";
    repo = "tree-sitter-asciidoc";
    rev = "882e43173427b831cd0d98ab3525501bed6ea214";
    hash = "sha256-55wgct1QB7Sg6tReZHgMK+Mn4wL+p1YU/1WPPjeUMvc=";
  };

  buildAsciidocGrammar = language: extraAttrs:
    neovimUtils.grammarToPlugin (tree-sitter.buildGrammar ({
        inherit language version src;
        location = "tree-sitter-${language}";
      }
      // extraAttrs));
in
  symlinkJoin {
    name = "nvim-treesitter-grammar-asciidoc-${version}";
    paths = [
      (buildAsciidocGrammar "asciidoc" {
        postPatch = ''
          substituteInPlace queries/injections.scm \
            --replace-fail '(?:[,#.%\\]])' '[,#.%\\]]'
        '';
      })
      (buildAsciidocGrammar "asciidoc_inline" {})
    ];

    meta = {
      description = "AsciiDoc block and inline tree-sitter grammars for Neovim";
      homepage = "https://github.com/cathaysia/tree-sitter-asciidoc";
      license = lib.licenses.asl20;
    };
  }
