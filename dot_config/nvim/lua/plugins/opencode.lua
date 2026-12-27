return {
  "nickjvandyke/opencode.nvim",
  config = function()
    ---@type opencode.Opts
    vim.g.opencode_opts = {
      -- config
    }
    vim.keymap.set("n", "goo", function()
      return require("opencode").operator() .. "_"
    end, { desc = "Mention line to Opencode", expr = true })
    vim.keymap.set({ "n", "x" }, "go", function()
      return require("opencode").operator()
    end, { desc = "Mention motion to Opencode", expr = true })
    vim.keymap.set("n", "<leader>ao", function()
      local p = vim.api.nvim_buf_get_name(0)
      if p ~= "" then
        require("opencode").mention(p)
      end
    end, { desc = "Mention current file to OpenCode" })
    require("lualine").setup({
      sections = {
        lualine_z = {
          {
            -- Show the OpenCode connection and session status
            require("opencode").statusline,
          },
        },
      },
    })
  end,
}
