# Copyright: Banki <development@xbanki.me>
#            Licensed under the MIT License.
#            See LICENSE for details.

{
  inputs,
  system,
  pkgs,
  lib,
  ...
}:

{
  extraPackages =
    if pkgs.stdenv.hostPlatform.isLinux then
      [
        inputs.nixpkgs-qml-language-server.packages.${system}.default
      ]
    else
      [ ];

  extraConfigLua =
    if pkgs.stdenv.hostPlatform.isLinux then
      ''
        vim.lsp.config("qml-language-server", {
          cmd = { "qml-language-server" },
          filetypes = { "qml" },
          root_markers = { { "qmldir", "shell.qml" }, ".git" },
        })

        vim.lsp.enable("qml-language-server")
      ''
    else
      "";

  plugins = {
    lspconfig.enable = true;
    schemastore = {
      json.enable = true;
      yaml.enable = true;
    };
  };

  lsp = {
    inlayHints.enable = true;
    keymaps = [
      {
        lspBufAction = "definition";
        key = "gd";
      }
      {
        lspBufAction = "declaration";
        key = "gD";
      }
      {
        lspBufAction = "references";
        key = "gr";
      }
      {
        lspBufAction = "implementation";
        key = "gi";
      }
      {
        lspBufAction = "type_definition";
        key = "gt";
      }
      {
        lspBufAction = "rename";
        key = "rr";
      }
      {
        lspBufAction = "hover";
        key = "<leader><space>";
      }
    ];

    servers = {
      gopls = {
        enable = true;
        config.settings = {
          completeUnimported = true;
          analyses = {
            fieldalignment = true;
            unusedvariable = true;
            shadow = true;
          };

          hints = {
            compositeLiteralFields = true;
            assignVariableTypes = true;
            rangeVariableTypes = true;
            parameterNames = true;
            constantValues = true;
            ignoredError = true;
          };
        };
      };

      harper_ls = {
        enable = true;
        config.settings."harper-ls".linters = {
          sentence_capitalization = false;
          linking_verbs = true;
          boring_words = true;
        };
      };

      lua_ls = {
        enable = true;
        config.settings.Lua = {
          workspace = {
            checkThirdParty = false;
            library = [
              (
                if pkgs.stdenv.hostPlatform.isLinux then
                  "${inputs.nixpkgs-hyprland.packages.${system}.hyprland}/share/hypr/stubs"
                else
                  null
              )

              (lib.nixvim.mkRaw ''
                vim.api.nvim_get_runtime_file("lua", true)
              '')
            ];
          };

          diagnostics.globals = [
            "vim"
            "hl"
          ];

          signatureHelp.enable = true;
          telemetry.enable = false;
          hint.enable = true;
        };
      };

      vtsls = {
        enable = true;
        config = {
          filetypes = [
            "typescriptreact"
            "javascriptreact"
            "typescript.jsx"
            "javascript.jsx"
            "typescript"
            "javascript"
            "vue"
          ];

          settings =
            let
              hints = {
                propertyDeclarationTypes.enabled = true;
                functionLikeReturnTypes.enabled = true;
                enumMemberValues.enabled = true;
                parameterNames.enabled = "all";
                parameterTypes.enabled = true;
                variableTypes.enabled = true;
              };

            in
            {
              javascript.inlayHints = hints;
              typescript = {
                tsserver.useSyntaxServer = false;
                inlayHints = hints;
              };

              vtsls.tsserver.globalPlugins = [
                {
                  location = lib.strings.concatStrings [
                    "${pkgs.vue-language-server}/"
                    "lib/language-tools/packages/"
                    "language-server/node_modules/"
                    "@vue/typescript-plugin"
                  ];

                  name = "@vue/typescript-plugin";
                  configNamespace = "typescript";
                  languages = [ "vue" ];
                }
              ];
            };
        };
      };

      rust_analyzer = {
        enable = true;
        config = {
          installCargo = true;
          installRustc = true;
        };
      };

      vue_ls = {
        enable = true;
        config.settings.vue.inlayHints = {
          inlineHandlerLeading = true;
          destructuredProps = true;
          optionsWrapper = true;
          missingProps = true;
          vBindShorthand = true;
        };
      };

      clangd = {
        enable = true;
        config.cmd = [
          "clangd"
          "--clang-tidy"
          "--background-index"
          "--completion-style=detailed"
        ];
      };

      markdown_oxide.enable = true;
      tailwindcss.enable = true;
      pyright.enable = true;
      bashls.enable = true;
      jsonls.enable = true;
      nil_ls.enable = true;
      yamlls.enable = true;
      cssls.enable = true;
      taplo.enable = true;
      html.enable = true;
    };
  };
}
