require "nvchad.autocmds"

vim.filetype.add {
  pattern = {
    [".*%.blade%.php"] = "blade",
  },
}

local blade_ft = vim.api.nvim_create_augroup("BladeFiletypeFix", { clear = true })

vim.api.nvim_create_autocmd({ "BufRead", "BufNewFile" }, {
  group = blade_ft,
  pattern = "*.blade.php",
  callback = function()
    vim.bo.filetype = "blade"
  end,
})

vim.api.nvim_create_autocmd("FileType", {
  group = blade_ft,
  pattern = "blade",
  callback = function()
    vim.bo.syntax = "blade"
  end,
})

vim.api.nvim_create_autocmd("FileType", {
  group = blade_ft,
  pattern = { "php", "blade" },
  callback = function()
    vim.bo.autoindent = true
  end,
})
