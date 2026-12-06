# Copyright: Banki <development@xbanki.me>
#            Licensed under the MIT License.
#            See LICENSE for details.

{
  inputs,
  system,
  pkgs,
  ...
}:

let
  lib = with inputs; nixpkgs.lib.extend nixpkgs-nixvim.lib.overlay;
  extraSpecialArgs = {
    inherit
      inputs
      system
      pkgs
      lib
      ;
  };

  modules = paths: map (path: import path extraSpecialArgs) paths;

in
{
  programs.nixvim = {
    nixpkgs.source = inputs.nixpkgs;
    defaultEditor = true;
    vimdiffAlias = true;
    vimAlias = true;
    viAlias = true;
    enable = true;
    imports = modules [
      ./indent-blankline.nix
      ./colorscheme.nix
      ./diagnostics.nix
      ./treesitter.nix
      ./telescope.nix
      ./markview.nix
      ./gitsigns.nix
      ./keymaps.nix
      ./conform.nix
      ./lualine.nix
      ./blink.nix
      ./lint.nix
      ./opts.nix
      ./lsp.nix
    ];

    extraConfigLua = ''
      if (vim.env.NVIM_DEV_ENV or "") ~= "" then
        vim.opt.rtp:prepend(vim.fn.expand(vim.env.NVIM_DEV_ENV))
      end
    '';

    # Enables plugins which do not require explicit configuration, or whose
    # default configuration fits the configuration needs.
    plugins = {
      nvim-autopairs.enable = true;
      web-devicons.enable = true;
    };
  };
}
