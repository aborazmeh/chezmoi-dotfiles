local loaded = {}

local function refresh_blink()
  vim.api.nvim_exec_autocmds("User", { pattern = "LuasnipSnippetsAdded", modeline = false })
end

local function load_file(path)
  if loaded[path] then
    return
  end
  loaded[path] = true
  local ok, err = pcall(require("luasnip.loaders.from_vscode").load_standalone, { path = path })
  if not ok then
    loaded[path] = nil
    vim.notify(("Failed to load snippets from %s: %s"):format(path, err), vim.log.levels.WARN)
  end
end

local function load_project_snippets(buf)
  buf = buf or vim.api.nvim_get_current_buf()
  if not vim.api.nvim_buf_is_loaded(buf) or vim.api.nvim_buf_get_name(buf) == "" then
    return
  end
  local root = vim.fs.root(buf, ".vscode")
  if not root then
    return
  end
  local dir = root .. "/.vscode"
  local ok, iter = pcall(vim.fs.dir, dir)
  if not ok then
    return
  end
  local loaded_any = false
  for name, kind in iter do
    if kind == "file" and name:match("%.code%-snippets$") then
      local path = dir .. "/" .. name
      if not loaded[path] then
        load_file(path)
        loaded_any = true
      end
    end
  end
  if loaded_any then
    refresh_blink()
  end
end

return {
  {
    "L3MON4D3/LuaSnip",
    config = function(_, opts)
      require("luasnip").setup(opts)

      vim.api.nvim_create_autocmd({ "BufEnter", "FileType" }, {
        group = vim.api.nvim_create_augroup("ProjectVscodeSnippets", { clear = true }),
        callback = function(args)
          load_project_snippets(args.buf)
        end,
      })
      load_project_snippets(vim.api.nvim_get_current_buf())
    end,
  },
}
