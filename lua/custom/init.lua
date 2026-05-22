-- ============================================
-- COLOREADO DE BLADE (syntax de Vim tradicional)
-- ============================================

-- Registrar filetype de Blade
vim.filetype.add({
  pattern = {
    ['.*%.blade%.php'] = 'blade',
  },
})

-- Crear grupo de autocommands
local blade_grp = vim.api.nvim_create_augroup("BladeSyntax", { clear = true })

-- Definir syntax de Blade
vim.api.nvim_create_autocmd("FileType", {
  group = blade_grp,
  pattern = "blade",
  callback = function()
    vim.cmd([[
      syn match BladeDirective /@[^ \t"'/()[]=]*/ containedin=ALL
      syn match BladeVariable /{{[^}]*}}/ containedin=ALL
      syn match BladeEcho /@{{[^}]*}}/ containedin=ALL
      syn match BladeComment /{\{2}[^}]*}\{2}/ containedin=ALL
      syn match BladeSection /@section\s\+['"][^'"]*['"]/ containedin=ALL
      syn match BladeInclude /@include\s*(['"][^'"]*['"])/ containedin=ALL
      syn match BladeExtends /@extends\s*(['"][^'"]*['"])/ containedin=ALL

      hi BladeDirective guifg=#c678dd gui=bold
      hi BladeVariable guifg=#98c379
      hi BladeEcho guifg=#61afef
      hi BladeComment guifg=#5c6370 gui=italic
      hi BladeSection guifg=#e5c07b
      hi BladeInclude guifg=#e06c75
      hi BladeExtends guifg=#e06c75
    ]])
  end,
})
