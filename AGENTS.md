# AGENTS

## Scope real del repo
- Esta carpeta es solo la capa de usuario de NvChad; el core se carga como plugin `NvChad/NvChad` en `init.lua` (branch `v2.5`).
- Los cambios efectivos viven en `lua/plugins/*.lua` y `lua/configs/*.lua`; `init.lua` carga `options`, `autocmds` y `mappings` después de `lazy.setup`.

## Prioridad Laravel/Blade (objetivo principal)
- Cuando algo de Blade falle, revisa primero conflictos de carga y filetype; en este repo hay más de una ruta de coloreado (Treesitter + `vim-blade` + sintaxis manual).
- `lua/configs/lazy.lua` desactiva runtime plugins base (`"syntax"` y `"ftplugin"` en `disabled_plugins`): esto puede romper resaltado/ft detection global, incluyendo Blade.
- `lua/options.lua` devuelve una spec de plugin en vez de opciones de editor y referencia `require "plugins.configs.treesitter"` (ruta no presente en este repo); esa personalización de parser Blade no está en el flujo normal de `lazy.nvim`.
- `lua/custom/init.lua` define `vim.filetype.add` + `autocmd` de sintaxis Blade, pero no se requiere desde ningún entrypoint actual; asumir que ese fallback no corre salvo que se importe explícitamente.
- `lua/plugins/init.lua` ya carga `jwalton512/vim-blade` para `ft = { "blade", "php", "html" }`; antes de añadir plugins nuevos, verifica si el conflicto es orden/carga de este plugin.

## Archivos críticos para diagnosticar Blade
- `init.lua`: orden de bootstrap y módulos cargados.
- `lua/configs/lazy.lua`: plugins runtime deshabilitados que afectan sintaxis.
- `lua/plugins/init.lua`: specs activas (`vim-blade`, `nvim-cmp`, `nvim-tree`, etc.).
- `lua/configs/treesitter.lua`: `ensure_installed` incluye `blade`, pero confirma que esta config esté realmente conectada al spec de `nvim-treesitter`.
- `lua/custom/init.lua`: fallback manual de sintaxis (actualmente huérfano).

## Verificación mínima tras tocar resaltado
- `stylua .`
- `nvim --headless "+Lazy! sync" +qa`
- `nvim --headless +qa`

## Convenciones que no romper
- Mantener estilo Lua de `.stylua.toml` (2 espacios, ancho 120, preferir comillas dobles).
- `mappings.lua` extiende `nvchad.mappings`; no reemplazarlo.
- En `nvim-cmp`, `<CR>` está intencionalmente sin confirmación automática; `<C-Space>` confirma.
- `nvim-tree` usa `quit_on_open = true` por diseño.
