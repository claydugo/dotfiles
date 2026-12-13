local M = {
  specs = {
    { src = "https://github.com/claydugo/dropbar.nvim", version = "fix/buf-modified-set-removal" },
  },
}

function M.config()
  local dropbar_api = require("dropbar.api")
  vim.keymap.set("n", "<Leader>;", dropbar_api.pick, { desc = "Pick symbols in winbar" })
end

return M
