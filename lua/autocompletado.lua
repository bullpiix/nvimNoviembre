-- lua/cmp.lua
local cmp = require("cmp")

cmp.setup({
snippet = {
expand = function(args)
  -- Si usas luasnip, actívalo aquí. Si no, comenta esta línea.
  require("luasnip").lsp_expand(args.body)
end,
},
mapping = cmp.mapping.preset.insert({
  ["<C-Space>"] = cmp.mapping.complete(),
  ["<CR>"] = cmp.mapping.confirm({ select = true }),

  ["<CR>"] = cmp.mapping(function(fallback)
    local luasnip = require("luasnip")
    if cmp.visible() then
      cmp.select_next_item()
    elseif luasnip.expand_or_jumpable() then
      luasnip.expand_or_jump()
    else
      fallback()
    end
  end, { "i", "s" }),

  ["<F5>"] = cmp.mapping(function(fallback)
    local luasnip = require("luasnip")
    if cmp.visible() then
      cmp.select_prev_item()
    elseif luasnip.jumpable(-1) then
      luasnip.jump(-1)
    else
      fallback()
    end
  end, { "i", "s" }),
}),

sources = cmp.config.sources({
{ name = "nvim_lsp", max_item_count = 5 },
{ name = "buffer", max_item_count = 5 },
{ name = "path", max_item_count = 5 },   
{ name = "luasnip", max_item_count = 5 },   

}),
})  

