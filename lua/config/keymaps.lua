-- lua/config/keymaps.lua

-- Small helper for consistency
local function map(mode, lhs, rhs, desc)
  vim.keymap.set(mode, lhs, rhs, {
    noremap = true,
    silent = true,
    desc = desc,
  })
end

-- ===== Basic actions =====
map("n", "<leader>w", "<cmd>w<CR>", "Save file")
map("n", "<leader>q", "<cmd>q<CR>", "Quit window")
map("n", "<leader>Q", "<cmd>qa!<CR>", "Quit all (force)")

-- ===== Window navigation =====
map("n", "<leader>h", "<C-w>h", "Window left")
map("n", "<leader>j", "<C-w>j", "Window down")
map("n", "<leader>k", "<C-w>k", "Window up")
map("n", "<leader>l", "<C-w>l", "Window right")

-- ===== Buffers =====
map("n", "<leader>bn", "<cmd>bnext<CR>", "Next buffer")
map("n", "<leader>bp", "<cmd>bprevious<CR>", "Previous buffer")
map("n", "<leader>bd", "<cmd>bdelete<CR>", "Delete buffer")

-- Reserve leader “namespaces” for later
-- <leader>f*  → Find/search (Telescope)
-- <leader>g*  → Git (when you add gitsigns/fugitive)
-- <leader>l*  → LSP (when you add LSP)
-- <leader>t*  → Toggles / terminal / tree
-- <leader>b*  → Buffer actions

return map  -- if you ever want to reuse the helper elsewhere

