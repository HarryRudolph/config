local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"

if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable",
    lazypath,
  })
end

vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
  {
    "junegunn/goyo.vim",
    cmd = "Goyo",
    keys = {
      { "<leader>g", "<cmd>Goyo<CR>", desc = "Toggle Goyo" },
    },
    init = function()
      vim.g.goyo_width = 100
      vim.g.goyo_height = "90%"
    end,
  },
  {
    "junegunn/limelight.vim",
    cmd = "Limelight",
    keys = {
      { "<leader>l", "<cmd>Limelight!!<CR>", desc = "Toggle Limelight" },
    },
    init = function()
      vim.g.limelight_conceal_guifg = "#777777"
      vim.g.limelight_default_coefficient = 0.7
    end,
  },
})

vim.api.nvim_create_user_command("Write", function()
  if vim.fn.exists("#goyo") == 0 then
    vim.cmd("Goyo")
  else
    vim.cmd("Limelight")
  end
end, {})

vim.api.nvim_create_user_command("WriteOff", function()
  if vim.fn.exists("#goyo") ~= 0 then
    vim.cmd("Goyo!")
  else
    vim.cmd("Limelight!")
  end
end, {})

local writing_group = vim.api.nvim_create_augroup("writing_mode", { clear = true })

vim.api.nvim_create_autocmd("User", {
  group = writing_group,
  pattern = "GoyoEnter",
  callback = function()
    vim.cmd("Limelight")
    vim.opt_local.wrap = true
    vim.opt_local.linebreak = true
    vim.opt_local.breakindent = true
    for _, lhs in ipairs({ "j", "k", "0", "$" }) do
      vim.keymap.set({ "n", "v" }, lhs, "g" .. lhs, { buffer = true })
    end
  end,
})

vim.api.nvim_create_autocmd("User", {
  group = writing_group,
  pattern = "GoyoLeave",
  callback = function()
    vim.cmd("Limelight!")
    vim.opt_local.wrap = false
    vim.opt_local.linebreak = false
    vim.opt_local.breakindent = false
    for _, lhs in ipairs({ "j", "k", "0", "$" }) do
      pcall(vim.keymap.del, { "n", "v" }, lhs, { buffer = true })
    end
  end,
})
