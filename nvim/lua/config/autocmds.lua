-- Autocommands

-- streamer-mode.nvim raises conceallevel, which triggers the built-in JSON
-- quote concealing. Force it off for json/jsonc so quotes stay visible.
vim.api.nvim_create_autocmd("FileType", {
  pattern = { "json", "jsonc" },
  callback = function()
    vim.opt_local.conceallevel = 0
  end,
})
