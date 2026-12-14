-- Minimal, zero-bloat Neovim configuration
-- Built from scratch for fast startup on 4 GB RAM

-- Leader key (Space) - used for custom shortcuts below
vim.g.mapleader = " "

-- Hybrid line numbers (exact number on current line, distance elsewhere)
vim.opt.number = true
vim.opt.relativenumber = true

-- Indentation (4 spaces, matching Hyprland Lua configs)
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.opt.smartindent = true

-- Search behavior
vim.opt.ignorecase = true      -- /hypr matches Hyprland
vim.opt.smartcase = true       -- /Hyprland stays case-sensitive
vim.opt.hlsearch = true        -- Highlight matches

-- UI & Ergonomics
vim.opt.cursorline = true      -- Subtle highlight on current line
vim.opt.scrolloff = 6          -- Keep 6 lines visible above/below cursor
vim.opt.signcolumn = "yes"     -- Prevent text from shifting left/right
vim.opt.wrap = false           -- Keep long config lines on one line
vim.opt.termguicolors = true   -- True 24-bit colors in Kitty

-- Sync yy / p directly with Wayland clipboard (wl-clipboard + cliphist!)
vim.opt.clipboard = "unnamedplus"

-- Built-in colorscheme + inherit Kitty's Catppuccin #1e1e2e background
vim.cmd.colorscheme("habamax")
vim.api.nvim_set_hl(0, "Normal", { bg = "NONE" })

-- Helpful starter shortcuts
vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<CR>", { desc = "Clear search highlight" })
vim.keymap.set("n", "<leader>w", "<cmd>w<CR>", { desc = "Save file" })
vim.keymap.set("n", "<leader>q", "<cmd>q<CR>", { desc = "Quit" })
