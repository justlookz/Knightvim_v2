local cmp_autopairs = require "nvim-autopairs.completion.cmp"
local cmp = require "cmp"
local luasnip = require "luasnip"

cmp.event:on(
    "confirm_done",
    cmp_autopairs.on_confirm_done()
)

cmp.setup {
    snippet = {
        expand = function(args)
            luasnip.lsp_expand(args.body)
        end,
    },

    formatting = {
        format = function(entry, vim_item)
            if vim.tbl_contains(
                { "path" },
                entry.source.name
            ) then
                local icon, hl_group = require "nvim-web-devicons"
                    .get_icon(
                        entry:get_completion_item()
                        .label
                    )

                if icon then
                    vim_item.kind = icon
                    vim_item.kind_hl_group = hl_group
                    return vim_item
                end
            end
            return require "lspkind" .cmp_format(
                    { with_text = false }
            )(entry, vim_item)
        end
    },
    mapping = {
        ["<CR>"] = cmp.mapping(function(fallback)
            if cmp.visible() then
                if luasnip.expandable() then
                    luasnip.expand()
                else
                    cmp.confirm({
                        select = true,
                    })
                end
            else
                fallback()
            end
        end),

        ["<Tab>"] = cmp.mapping(function(fallback)
            if cmp.visible() then
                cmp.select_next_item()
            elseif luasnip.locally_jumpable(1) then
                luasnip.jump(1)
            else
                fallback()
            end
        end, { "i", "s" }),
        ["<S-Tab>"] = cmp.mapping(function(fallback)
            if cmp.visible() then
                cmp.select_prev_item()
            elseif luasnip.locally_jumpable(-1) then
                luasnip.jump(-1)
            else
                fallback()
            end
        end, { "i", "s" }),
    },

    sources = cmp.config.sources({
        { name = "nvim_lsp" },
        { name = "luasnip" },
    }, {
        { name = "buffer" },
        { name = "calc" },
    }),

    window = {
        completion = {
            winhighlight =
                "Normal:Pmenu,FloatBorder:Pmenu,Search:None",
            col_offset = -3,
            side_padding = 0,
        },
    },

    view = {            
        entries = "native"
    },
}

cmp.setup.cmdline({ "/", "?" }, {
    mapping = cmp.mapping.preset.cmdline(),
    sources = {
        { name = "buffer" }
    }
})

vim.lsp.config("*", {
    capabilities = require "cmp_nvim_lsp"
        .default_capabilities()
})
