return {
  {
    "yetone/avante.nvim",
    dependencies = {
      "ColinKennedy/mega.cmdparse",
      "ColinKennedy/mega.logging",
    },
    opts = {
      provider = "opencode",
      acp_providers = {
        ["opencode"] = {
          command = vim.fn.exepath("opencode") ~= "" and vim.fn.exepath("opencode")
            or vim.fn.expand("opencode2" or "opencode"),
          args = { "acp" },
        },
      },
    },
  },
}
