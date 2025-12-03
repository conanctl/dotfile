-- lua/plugins/telescope.lua

return {
  "nvim-telescope/telescope.nvim",
  tag = "v0.1.8", -- or whatever version you like
  dependencies = { "nvim-lua/plenary.nvim" },

  cmd = "Telescope", -- load when :Telescope is run
  keys = function()
    local builtin = require("telescope.builtin")

    return {
      { "<leader>ff", builtin.find_files, desc = "Find files" },
      { "<leader>fg", builtin.live_grep,  desc = "Live grep" },
      { "<leader>fb", builtin.buffers,    desc = "List buffers" },
      { "<leader>fh", builtin.help_tags,  desc = "Help tags" },
    }
  end,
}

