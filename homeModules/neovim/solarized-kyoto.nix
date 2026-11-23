{ pkgs, lib }:

let
  palette = {
    bg      = "#001419";
    fg      = "#839496";
    comment = "#859900";
    keyword = "#b58900";
    string  = "#839496";
    func    = "#6c71c4";
    cursor  = "#96aaac";
  };

  highlights = {
    Normal     = { fg = palette.fg; bg = palette.bg; };
    CursorLine = { bg = palette.cursor; };
    LineNr     = { fg = palette.comment; };
    Comment    = { fg = palette.comment; italic = true; };
    Keyword    = { fg = palette.keyword; bold = true; };
    String     = { fg = palette.string; };
    Function   = { fg = palette.func; };

    "@keyword"  = { link = "Keyword"; };
    "@string"   = { link = "String"; };
    "@function" = { link = "Function"; };
  };
in
pkgs.vimUtils.buildVimPlugin {
  name = "solarized-kyoto-theme";
  src = pkgs.writeTextDir "colors/solarized-kyoto.lua" ''
    vim.cmd("hi clear")
    vim.g.colors_name = "solarized-kyoto"
    vim.o.termguicolors = true

    local highlights = ${lib.generators.toLua {} highlights}
    for group, opts in pairs(highlights) do
      vim.api.nvim_set_hl(0, group, opts)
    end
  '';
}


