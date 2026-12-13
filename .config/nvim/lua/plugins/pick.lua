local M = {}

function M.config()
  local pick = require("mini.pick")
  pick.setup({
    mappings = {
      move_down = "<C-j>",
      move_up = "<C-k>",
    },
    window = {
      prompt_prefix = "🔬 ",
    },
  })
  vim.ui.select = pick.ui_select

  pick.registry.files = function()
    return pick.builtin.cli({
      command = {
        "rg",
        "--files",
        "--hidden",
        "--color=never",
        "--glob=!**/.git/**",
        "--glob=!**/build/**",
        "--glob=!*.cpython*",
        "--glob=!*.{jpg,jpeg,png,mp4,nc,tif,bmp,npy,ipynb,ui,fig,xls,ttf,pdf,bin}",
      },
    }, { source = { name = "Files" } })
  end

  vim.keymap.set("n", "<leader>f", function()
    pick.registry.files()
  end, { desc = "Find files" })
  vim.keymap.set("n", "<leader>g", function()
    pick.builtin.grep_live({
      tool = "rg",
      globs = {
        "!**/build/**",
        "!*.cpython*",
        "!*.{jpg,jpeg,png,mp4,nc,tif,bmp,npy,ipynb,ui,fig,xls,ttf,pdf,bin}",
      },
    })
  end, { desc = "Live grep" })
  vim.keymap.set("n", "<leader>d", vim.lsp.buf.definition, { desc = "LSP definitions" })
  vim.keymap.set("n", "<leader>t", vim.lsp.buf.type_definition, { desc = "LSP type definitions" })

  vim.api.nvim_create_autocmd("VimEnter", {
    group = vim.api.nvim_create_augroup("pick_startup", { clear = true }),
    callback = function()
      local arg = vim.fn.argv(0)
      if arg and (vim.fn.isdirectory(arg) ~= 0 or arg == "") then
        vim.defer_fn(function()
          if vim.bo[0].filetype ~= "netrw" then
            pick.registry.files()
          end
        end, 100)
      end
    end,
  })
end

return M
