return {
    {
        "bjarneo/aether.nvim",
        name = "aether",
        priority = 1000,
        opts = {
            disable_italics = false,
            colors = {
                -- Monotone shades (base00-base07)
                base00 = "#101010", -- Default background
                base01 = "#38385a", -- Lighter background (status bars)
                base02 = "#101010", -- Selection background
                base03 = "#38385a", -- Comments, invisibles
                base04 = "#ffffff", -- Dark foreground
                base05 = "#ffffff", -- Default foreground
                base06 = "#ffffff", -- Light foreground
                base07 = "#ffffff", -- Light background

                -- Accent colors (base08-base0F)
                base08 = "#bfbfc7", -- Variables, errors, red
                base09 = "#69c3b3", -- Integers, constants, orange
                base0A = "#c5c6cb", -- Classes, types, yellow
                base0B = "#402067", -- Strings, green
                base0C = "#66c8bb", -- Support, regex, cyan
                base0D = "#c6c4cd", -- Functions, keywords, blue
                base0E = "#664783", -- Keywords, storage, magenta
                base0F = "#32243e", -- Deprecated, brown/yellow
            },
        },
        config = function(_, opts)
            require("aether").setup(opts)
            vim.cmd.colorscheme("aether")

            -- Enable hot reload
            require("aether.hotreload").setup()
        end,
    },
    {
        "LazyVim/LazyVim",
        opts = {
            colorscheme = "aether",
        },
    },
}
