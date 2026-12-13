local function color_my_pencils(color)
    color = color or "gruvbox"
    vim.cmd.colorscheme(color)

    vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
    vim.api.nvim_set_hl(0, "NormalFloat", { fg = "#ebdbb2", bg = "#1d2021" })
end

require("gruvbox").setup({
    terminal_colors = true,
    undercurl = true,
    underline = false,
    bold = true,
    italic = {
        strings = false,
        emphasis = false,
        comments = false,
        operators = false,
        folds = false,
    },
    strikethrough = true,
    invert_selection = false,
    invert_signs = false,
    invert_tabline = false,
    invert_intend_guides = false,
    inverse = true,
    contrast = "",
    palette_overrides = {},
    overrides = {
        -- float background is gruvbox hard (bg0_h), with a bright border for contrast
        FloatBorder = { fg = "#8ec07c", bg = "#1d2021" },
        FloatTitle = { fg = "#fabd2f", bg = "#1d2021", bold = true },
    },
    dim_inactive = false,
    transparent_mode = false,
})

vim.o.winborder = "rounded"

color_my_pencils()

require("tokyonight").setup({
    style = "storm",
    transparent = true,
    terminal_colors = true,
    styles = {
        comments = { italic = false },
        keywords = { italic = false },
        sidebars = "dark",
        floats = "dark",
    },
})

require('rose-pine').setup({
    disable_background = true,
    styles = {
        italic = false,
    },
})
