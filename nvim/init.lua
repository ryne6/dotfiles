-- ============================================
-- Neovim 基础配置
-- ============================================

-- Leader 键设置为空格
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- ============================================
-- 键位映射 (同步自 VSCode Vim)
-- ============================================

local keymap = vim.keymap.set
local opts = { noremap = true, silent = true }

-- H: 跳到行首非空字符
keymap("n", "H", "^", opts)
keymap("v", "H", "^", opts)

-- L: 跳到行尾非空字符
keymap("n", "L", "g_", opts)
keymap("v", "L", "g_", opts)

-- J: 向下移动 5 行
keymap("n", "J", "5j", opts)
keymap("v", "J", "5j", opts)

-- K: 向上移动 5 行
keymap("n", "K", "5k", opts)
keymap("v", "K", "5k", opts)

-- <Leader>u: 切换大小写
keymap("n", "<Leader>u", "~", opts)

-- <Leader>df: 选中到匹配括号并删除
keymap("n", "<Leader>df", "V$%d", opts)
