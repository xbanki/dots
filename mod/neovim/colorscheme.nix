# Copyright: Banki <development@xbanki.me>
#            Licensed under the MIT License.
#            See LICENSE for details.

{ ... }:

{
  # FIXME(xbanki): Temporarily use off-the-shelf theme as I develop my own.
  colorscheme = null;
  colorschemes.nightfox.enable = true;
  extraConfigLua = ''
    local function set_colorscheme()
      if vim.o.background == "dark" then
        vim.cmd.colorscheme("duskfox")
      else
        vim.cmd.colorscheme("dayfox")
      end
    end

    vim.api.nvim_create_autocmd("OptionSet", {
      pattern = "background",
      callback = set_colorscheme,
    })

    set_colorscheme()
  '';
}
