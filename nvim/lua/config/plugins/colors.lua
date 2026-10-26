-- Colorscheme plugins migrated from lazy.nvim to vim.pack format
-- Returns a list of specs (use vim.list_extend to merge into vim.pack.add)

function ColorMyPencils(color)
    color = color or "everforest"
    vim.cmd.colorscheme(color)

    -- TokyoNight-calibrated "TokyoForest" syntax & UI hierarchy
    -- Rotates TokyoNight Storm's monochromatic spine from 274° (indigo) -> 163° (deep spruce)
    -- while preserving TokyoNight's exact OKLCH lightness (L), chroma (C), and semantic token map
    if color == "everforest" then
        local set_hl = function(group, spec)
            vim.api.nvim_set_hl(0, group, spec)
        end

        -- 1. Monochromatic spine: Gutter, Comments, Brackets (all locked to H ~ 163° like TokyoNight's 274°)
        set_hl("LineNr",       { fg = "#334f42" }) -- TN fg_gutter (L=0.40, C=0.040, H=164°)
        set_hl("Comment",      { fg = "#4c7361" }) -- TN comment (L=0.52, C=0.053, H=164° - deep shaded foliage)
        set_hl("TSComment",    { fg = "#4c7361" })
        set_hl("@comment",     { fg = "#4c7361" })
        local fg_dark = { fg = "#9ab8a9" }         -- TN fg_dark (L=0.76, C=0.039, H=164°) for brackets (), {}
        for _, grp in ipairs({ "TSPunctBracket", "@punctuation.bracket" }) do
            set_hl(grp, fg_dark)
        end

        -- 2. Keywords: Dusk Pine-Blue (#659ea8, L=0.66) for @keyword & PreProc (matches TN purple L=0.655),
        --    and Twilight Heather (#b592c9, L=0.71) for control flow / @keyword.function (matches TN magenta)
        local kw_dusk = { fg = "#659ea8" }
        for _, grp in ipairs({
            "Keyword", "Include", "PreProc", "Define", "PreCondit",
            "TSKeyword", "TSInclude", "TSPreProc", "TSDefine",
            "@keyword", "@keyword.import", "@keyword.directive", "@lsp.type.keyword",
        }) do
            set_hl(grp, kw_dusk)
        end
        local kw_heather = { fg = "#b592c9" }
        for _, grp in ipairs({
            "Statement", "Conditional", "Repeat", "Exception",
            "TSConditional", "TSRepeat", "TSKeywordFunction", "TSKeywordReturn", "TSConstructor",
            "@keyword.function", "@keyword.return", "@keyword.conditional", "@keyword.repeat", "@constructor",
        }) do
            set_hl(grp, kw_heather)
        end

        -- 3. Operators & Delimiters: Cool Brook Mist (#8bd1cc, L=0.81, C=0.071 - matches TN blue5 #89ddff)
        local brook_op = { fg = "#8bd1cc" }
        for _, grp in ipairs({
            "Operator", "Delimiter", "TSOperator", "TSKeywordOperator", "TSPunctDelimiter", "TSPunctSpecial",
            "@operator", "@keyword.operator", "@punctuation.delimiter", "@punctuation.special",
        }) do
            set_hl(grp, brook_op)
        end

        -- 4. Functions & Methods: Canopy Jade (#6db596, L=0.717, C=0.086 - matches TN blue #7aa2f7 L=0.719)
        local jade_fn = { fg = "#6db596" }
        for _, grp in ipairs({
            "Function", "TSFunction", "TSFunctionCall", "TSMethod", "TSMethodCall",
            "@function", "@function.call", "@function.method", "@function.method.call",
            "@method", "@method.call", "@lsp.type.function", "@lsp.type.method",
        }) do
            set_hl(grp, jade_fn)
        end

        -- 5. Properties & Fields: Mint Eucalyptus (#6dd1b8, L=0.793, C=0.102 - matches TN green1 #73daca)
        local mint_prop = { fg = "#6dd1b8" }
        for _, grp in ipairs({
            "TSField", "TSProperty", "@field", "@property", "@variable.member",
            "@lsp.type.property", "@lsp.type.enumMember",
        }) do
            set_hl(grp, mint_prop)
        end

        -- 6. Strings: Fresh Leaf Green (#98c973, L=0.788, C=0.116 - matches TN green #9ece6a)
        local leaf_str = { fg = "#98c973" }
        for _, grp in ipairs({
            "String", "Character", "TSString", "TSCharacter", "@string", "@character", "@lsp.type.string",
        }) do
            set_hl(grp, leaf_str)
        end

        -- 7. Types & Builtin Functions: Glacial Stream Teal (#56bdbf, L=0.739, C=0.095 - matches TN blue1 #2ac3de)
        local stream_type = { fg = "#56bdbf" }
        for _, grp in ipairs({
            "Type", "Typedef", "StorageClass", "Structure", "Special", "SpecialChar",
            "TSType", "TSTypeBuiltin", "TSTypeDefinition", "TSFuncBuiltin", "TSConstBuiltin",
            "@type", "@type.builtin", "@type.definition", "@function.builtin", "@constant.builtin",
            "@lsp.type.type", "@lsp.type.class", "@lsp.type.struct", "@lsp.type.interface", "@lsp.type.enum",
        }) do
            set_hl(grp, stream_type)
        end

        -- 8. Parameters: Sunlit Amber (#dfb06a, L=0.785, C=0.104 - matches TN yellow #e0af68)
        local amber_param = { fg = "#dfb06a" }
        for _, grp in ipairs({
            "TSParameter", "TSParameterReference", "@variable.parameter", "@parameter", "@lsp.type.parameter",
        }) do
            set_hl(grp, amber_param)
        end

        -- 9. Constants, Numbers & Booleans: Cedar Terracotta (#eb9b67, L=0.759, C=0.118 - matches TN orange #ff9e64)
        local cedar_const = { fg = "#eb9b67" }
        for _, grp in ipairs({
            "Constant", "Number", "Float", "Boolean", "TSConstant", "TSNumber", "TSFloat", "TSBoolean",
            "@constant", "@number", "@number.float", "@float", "@boolean", "@lsp.type.number",
        }) do
            set_hl(grp, cedar_const)
        end

        -- 10. Builtin Variables (self/this) & Errors: Wild Berry (#e87888, L=0.704 - matches TN red #f7768e)
        local berry_builtin = { fg = "#e87888" }
        for _, grp in ipairs({ "TSVariableBuiltin", "@variable.builtin", "@module.builtin" }) do
            set_hl(grp, berry_builtin)
        end

        -- 11. TokyoNight-style UI accents (orange CursorLineNr & MatchParen, crisp borders)
        set_hl("CursorLineNr", { fg = "#eb9b67", bg = "#22342b", bold = true })
        set_hl("MatchParen",   { fg = "#eb9b67", bg = "#2b4237", bold = true })
        set_hl("FloatBorder",  { fg = "#4c7361", bg = "#131e19" })
        set_hl("WinSeparator", { fg = "#22342b", bg = "none", bold = true })
    end
end

return {
    -- Primary colorscheme (loaded on startup)
    {
        src = 'https://github.com/folke/tokyonight.nvim',
        data = {
            setup = function()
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
            end
        }
    },

    {
        src = 'https://github.com/ellisonleao/gruvbox.nvim',
        data = {
            setup = function()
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
                    overrides = {},
                    dim_inactive = false,
                    transparent_mode = false,
                })
            end,
        }
    },

    {
        src = 'https://github.com/rose-pine/neovim',
        data = {
            setup = function()
                require('rose-pine').setup({
                    styles = {
                        italic = false,
                    },
                })
            end
        }
    },

    {
        src = 'https://github.com/navarasu/onedark.nvim',
        data = {
            setup = function()
                require('onedark').setup {
                    style = 'darker',
                    italic = false
                }
            end
        }
    },

    {
        src = 'https://github.com/sainnhe/everforest',
        data = {
            setup = function()
                vim.g.everforest_enable_italic = 0
                vim.g.everforest_background = 'hard'
                vim.g.everforest_disable_italic_comment = 1
                vim.g.everforest_ui_contrast = 'high'
                vim.g.everforest_float_style = 'dim'

                -- TokyoNight-calibrated "TokyoForest" palette:
                -- Rotates TokyoNight Storm's 274° indigo spine to 163° deep spruce canopy
                -- while matching its exact OKLCH Lightness (L) and Chroma (C) profile:
                --   * ActiveWindow (0.85 * bg0) lands at #17241e (L=0.246, matching TN bg_dark1/bg_dark)
                --   * fg (#bed6c9) is tinted with the 163° canopy hue at L=0.855 (matching TN fg #c0caf5 L=0.846)
                vim.g.everforest_colors_override = {
                    -- Monochromatic 163° Spruce Spine (matches TokyoNight Storm bg_dark1 -> fg_gutter)
                    bg_dim      = { '#131e19', '232' }, -- Floats / sidebars (L=0.223, H=165°)
                    bg0         = { '#1c2b24', '233' }, -- Base bg (L=0.273; ActiveWindow dims to #17241e L=0.246)
                    bg1         = { '#22342b', '234' }, -- CursorLine / bg_highlight (L=0.306, matches TN #292e42 L=0.306)
                    bg2         = { '#273b31', '235' }, -- Pmenu, statusline, float titles
                    bg3         = { '#2e463a', '236' }, -- Lualine b, TabLine, folded lines
                    bg4         = { '#334f42', '237' }, -- Gutter / LineNr / split borders (L=0.401, matches TN #3b4261)
                    bg5         = { '#4c7361', '238' }, -- Shaded foliage guides (L=0.521, matches TN comment #565f89)

                    -- Tinted background highlights
                    bg_visual   = { '#264236', '22'  }, -- Canopy selection highlight
                    bg_green    = { '#203b2e', '22'  }, -- DiffAdd tint
                    bg_blue     = { '#1e383b', '17'  }, -- DiffChange tint
                    bg_yellow   = { '#363120', '136' }, -- Warning tint
                    bg_red      = { '#3b2429', '52'  }, -- DiffDelete tint
                    bg_purple   = { '#30273b', '54'  }, -- Hint tint

                    -- Foregrounds: TokyoNight Storm OKLCH lightness/chroma mapped to forest ecology
                    green       = { '#98c973', '142' }, -- Fresh leaf green (Strings: L=0.788, matches TN #9ece6a)
                    aqua        = { '#6dd1b8', '108' }, -- Mint eucalyptus (Properties/Fields: L=0.793, matches TN #73daca)
                    blue        = { '#6db596', '109' }, -- Canopy jade (Functions/Methods: L=0.717, matches TN #7aa2f7)
                    yellow      = { '#dfb06a', '214' }, -- Sunlit amber (Parameters/Warnings: L=0.785, matches TN #e0af68)
                    orange      = { '#eb9b67', '208' }, -- Cedar terracotta (Constants/Numbers: L=0.759, matches TN #ff9e64)
                    red         = { '#e87888', '167' }, -- Wild berry (Errors/Builtins: L=0.704, matches TN #f7768e)
                    purple      = { '#b592c9', '175' }, -- Twilight heather (Control keywords: L=0.711, matches TN #bb9af7)

                    -- Monochromatic 163° text & comments (matches TN fg, fg_dark, comment)
                    fg          = { '#bed6c9', '223' }, -- Canopy mist text (L=0.855, C=0.031, H=162° - matches TN #c0caf5)
                    grey0       = { '#334f42', '243' }, -- Gutter (L=0.401, matches TN fg_gutter)
                    grey1       = { '#4c7361', '245' }, -- Comments (L=0.521, C=0.053, H=164° - matches TN comment)
                    grey2       = { '#9ab8a9', '247' }, -- Dark fg / brackets (L=0.756, matches TN fg_dark #a9b1d6)

                    -- Statusline accents
                    statusline1 = { '#6db596', '142' }, -- Canopy jade mode badge (matches TN blue mode badge)
                    statusline2 = { '#bed6c9', '223' },
                    statusline3 = { '#e87888', '167' },
                }

                ColorMyPencils("everforest")
            end
        }
    },
    {
        src = 'https://github.com/idr4n/andromeda.nvim',
        data = {}
    },

    {
        src = 'https://github.com/ikelaiah/nebula-drift-omega',
        data = {}
    },
    {
        src = 'https://github.com/catppuccin/nvim',
        data = {}
    },
    {
        src = 'https://github.com/shaunsingh/nord.nvim',
        data = {
            setup = function ()
                vim.g.nord_italic = false
            end
        }
    },
}
