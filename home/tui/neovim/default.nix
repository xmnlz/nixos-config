{
  lib,
  pkgs,
  ...
}: let
  mimeTypes = [
    "text/plain"
    "text/markdown"
    "text/css"
    "text/javascript"
    "text/x-python"
    "text/x-lua"
    "text/x-csrc"
    "text/x-chdr"
    "text/x-c++src"
    "text/x-c++hdr"
    "text/x-go"
    "text/x-rust"
    "text/x-sql"
    "application/json"
    "application/xml"
    "application/x-yaml"
    "application/toml"
    "application/x-shellscript"
  ];
in {
  programs.neovim = {
    enable = true;
    defaultEditor = true;
    viAlias = true;
    vimAlias = true;

    extraPackages = with pkgs; [
      # lsp's
      nixd
      pyright
      typescript
      svelte-language-server
      vscode-langservers-extracted
      tailwindcss-language-server
      lua-language-server
      zls
      gopls
      tinymist
      docker-language-server
      qt6.qtdeclarative
      kdePackages.qt5compat

      # formatter's (biome doubles as the biome LSP)
      alejandra
      biome
      prettierd
      stylua
      taplo
      yamlfix
      clang-tools # clang-format
      ktlint
      buf
      # rustfmt/gofmt/zigfmt come from the project devshell, not from here
    ];

    plugins = with pkgs.vimPlugins; [
      neomodern-nvim
      blink-cmp
      conform-nvim
      nvim-lspconfig
      telescope-nvim
      telescope-ui-select-nvim
      telescope-fzf-native-nvim
      plenary-nvim
      gitsigns-nvim
      diffview-nvim

      (nvim-treesitter.withPlugins (p: [
        p.lua
        p.nix
        p.python
        p.rust
        p.typescript
        p.tsx
        p.javascript
        p.bash
        p.go
        p.zig
        p.kotlin
        p.html
        p.css
        p.svelte
        p.dockerfile
        p.json
        p.yaml
        p.toml
        p.markdown
        p.markdown_inline
        # not in nvim-treesitter; its own highlights.scm gets installed with it
        (pkgs.tree-sitter.buildGrammar {
          language = "gritql";
          version = "0-unstable-2026-10-25";
          src = pkgs.fetchFromGitHub {
            owner = "getgrit";
            repo = "tree-sitter-gritql";
            rev = "ecaec54b30685c23e65013b2f116a1fb65284f2e";
            hash = "sha256-LxdiSPJQCGXpCti0LQVqHwMmqpxbsPAb8Q9X+D1FM80=";
          };
        })
      ]))
    ];
  };

  xdg.configFile."nvim".source = ./nvim;

  xdg.desktopEntries.nvim = {
    name = "Neovim";
    genericName = "Text Editor";
    exec = "ghostty -e nvim %F";
    icon = "nvim";
    terminal = false;
    categories = ["Utility" "TextEditor"];
    mimeType = mimeTypes;
  };

  xdg.mimeApps.defaultApplications = lib.genAttrs mimeTypes (_: ["nvim.desktop"]);
}
