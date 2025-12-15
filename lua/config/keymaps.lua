-- Standard vim keymaps
vim.keymap.set("n", "<leader>pd", vim.cmd.Ex)
vim.keymap.set("i", "jk", "<Esc>")
vim.keymap.set("n", "<C-v>", '"+p')


-- Telescope keymaps
local builtin = require('telescope.builtin')
vim.keymap.set('n', '<leader>ff', builtin.find_files, { desc = 'Telescope find files' })
vim.keymap.set('n', '<leader>fg', builtin.live_grep, { desc = 'Telescope live grep' })
vim.keymap.set('n', '<leader>fb', builtin.buffers, { desc = 'Telescope buffers' })
vim.keymap.set('n', '<leader>fh', builtin.help_tags, { desc = 'Telescope help tags' })
vim.keymap.set('n', '<C-p>', builtin.git_files, {desc = 'Telescope find files in git repo'})


-- Harpoon keymaps
local harpoon = require("harpoon")

vim.keymap.set("n", "<leader>a", function() harpoon:list():add() end, { desc = 'Adds file to harpoon'})
vim.keymap.set("n", "<C-e>", function() harpoon.ui:toggle_quick_menu(harpoon:list()) end, { desc = 'Toggles the harp menu'})
vim.keymap.set("n", "<C-1>", function() harpoon:list():select(1) end, { desc = 'Selects the first buffer in the harpoon menu'})
vim.keymap.set("n", "<C-2>", function() harpoon:list():select(2) end, { desc = 'Selects the second buffer in the harpoon menu'})
vim.keymap.set("n", "<C-3>", function() harpoon:list():select(3) end, { desc = 'Selects the third buffer in the harpoon menu'})
vim.keymap.set("n", "<C-4>", function() harpoon:list():select(4) end, { desc = 'Selects the fourth buffer in the harpoon menu'})
vim.keymap.set("n", "<C-5>", function() harpoon:list():select(5) end, { desc = 'Selects the fifth buffer in the harpoon menu'})

-- Toggle previous & next buffers stored within Harpoon list
vim.keymap.set("n", "<C-S-P>", function() harpoon:list():prev() end, { desc = 'Goes to the previous file in the harpoon list'})
vim.keymap.set("n", "<C-S-N>", function() harpoon:list():next() end, { desc = 'Goes to the next file in the harpoon list'})

-- Neo-tree keymaps
local neotree = require("neo-tree")

vim.keymap.set('n', '<leader>e', ':Neotree filesystem reveal left<CR>', {})
vim.keymap.set('n', '<leader>ft', vim.lsp.buf.format, {})
