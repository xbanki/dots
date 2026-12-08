# Copyright: Banki <development@xbanki.me>
#            Licensed under the MIT License.
#            See LICENSE for details.

{ pkgs, lib, ... }:

{
  extraPackages = with pkgs; [
    clang-tools
    nixfmt
  ];

  plugins.conform-nvim = {
    enable = true;
    settings = {
      notify_no_formatters = false;
      notify_on_error = true;
      format_after_save = {
        stop_after_first = true;
        lsp_format = "fallback";
        timeout_ms = 512;
      };

      formatters_by_ft =
        let
          javascript = prettier ++ [ "biome" ];
          c = [ "clang_format" ];
          prettier = [
            "prettierd"
            "prettier"
          ];

        in
        {
          python =
            lib.nixvim.listToUnkeyedAttrs [
              "isort"
              "black"
            ]
            // {
              stop_after_first = false;
            };

          go =
            lib.nixvim.listToUnkeyedAttrs [
              "golines"
              "gofmt"
            ]
            // {
              stop_after_first = false;
            };

          typescriptreact = javascript;
          javascriptreact = javascript;
          typescript = javascript;
          javascript = javascript;
          json5 = javascript;
          jsonc = javascript;
          json = javascript;
          lua = [ "stylua" ];
          nix = [ "nixfmt" ];
          objcpp = c;
          objc = c;
          cpp = c;
          c = c;
        };
    };
  };
}
