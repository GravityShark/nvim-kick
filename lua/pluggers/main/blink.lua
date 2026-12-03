return {
    'saghen/blink.cmp',
    event = { 'InsertEnter', 'CmdlineEnter', 'VeryLazy' },
    dependencies = {
        {
            'L3MON4D3/LuaSnip',
            version = 'v2.*',
            dependencies = {
                'paperbenni/neovim-latex-suite',
                'rafamadriz/friendly-snippets',
            },
            opts = {
                update_events = 'TextChanged,TextChangedI',
                enable_autosnippets = true,
            },
            config = function(_, opts)
                require('luasnip').setup(opts)
                require('luasnip.loaders.from_lua').lazy_load()
                require('luasnip.loaders.from_vscode').lazy_load()
                require('neovim-latex-suite').setup({
                    filetypes = { 'markdown' },
                })
            end,
        },
    },
    -- use a release tag to download pre-built binaries
    version = '1.*',

    ---@module 'blink.cmp'
    ---@type blink.cmp.Config
    opts = {
        keymap = {
            -- the tab is super
            preset = 'super-tab',
            ['<C-n>'] = {
                'show_and_insert_or_accept_single',
                'select_next',
                'fallback',
            },
            ['<C-y>'] = { 'select_and_accept', 'fallback' },
        },

        appearance = { nerd_font_variant = 'mono' },

        snippets = { preset = 'luasnip' },
        sources = { default = { 'lsp', 'path', 'snippets', 'buffer' } },

        -- experimental auto-brackets support
        completion = {
            trigger = {
                show_in_snippet = true,
                show_on_backspace_in_keyword = true,
                show_on_keyword = true,
                show_on_trigger_character = true,
                show_on_accept_on_trigger_character = true,
            },
            documentation = { window = { border = 'single' } },
            list = {
                selection = {
                    preselect = function(_)
                        return not require('blink.cmp').snippet_active({
                            direction = 1,
                        })
                    end,
                },
            },
        },

        -- Experimental signature help support
        -- (the thing that appears if you're inside a function argument)
        signature = { enabled = true, window = { border = 'single' } },

        -- See the fuzzy documentation for more information
        fuzzy = { implementation = 'prefer_rust_with_warning' },

        cmdline = {
            enabled = true,
            keymap = {
                ['<Down>'] = { 'select_next', 'fallback' },
                ['<Up>'] = { 'select_prev', 'fallback' },
            },
        },
    },

    opts_extend = { 'sources.default' },
}
