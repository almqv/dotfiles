require("nvchad.configs.lspconfig").defaults()

local servers = {
  "html",
  "cssls",
  "ts_ls",
  "clangd",
  "rust_analyzer",
  "vhdl_ls",
  "hls",
  "tailwindcss",
  "pyright",
  "julials",
  "lua_ls",
  "verible", -- systemverilog
  -- "svls", -- systemverilog
}

-- Keep Tailwind's upstream filetypes except plain Markdown.
vim.lsp.config("tailwindcss", {
  filetypes = vim.tbl_filter(function(ft)
    return ft ~= "markdown"
  end, vim.lsp.config.tailwindcss.filetypes),
})

vim.lsp.enable(servers)

-- read :h vim.lsp.config for changing options of lsp servers
