return {
  {
    "nvim-lualine/lualine.nvim",
    event = "VeryLazy",
    opts = function(_, opts)
      opts.options = opts.options or {}
      opts.options.theme = "syria"
      opts.sections = opts.sections or {}
      opts.sections.lualine_x = opts.sections.lualine_x or {}
      table.insert(opts.sections.lualine_x, 1, {
        function()
          if not package.loaded["pomo"] then
            return ""
          end
          local timer = require("pomo").get_first_to_finish()
          if timer == nil then
            return ""
          end
          return "󰄉 " .. tostring(timer)
        end,
      })
      return opts
    end,
  },
}
