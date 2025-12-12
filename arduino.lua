return {
  {
    "neovim/nvim-lspconfig",

    config = function()
      local lspconfig = require "lspconfig"
      local home = os.getenv "HOME"

      -- Paths
      local cli_config = home .. "/.arduino15/arduino-cli.yaml"
      local clangd = vim.fn.exepath "clangd"
      local als = vim.fn.exepath "arduino-language-server"
      local cli = vim.fn.exepath "arduino-cli"

      -- Checks
      if clangd == "" then
        vim.notify("[Arduino LSP] clangd not found in PATH", vim.log.levels.ERROR)
        return
      end

      if als == "" then
        vim.notify("[Arduino LSP] arduino-language-server not found", vim.log.levels.ERROR)
        return
      end

      if cli == "" then
        vim.notify("[Arduino LSP] arduino-cli not found", vim.log.levels.ERROR)
        return
      end

      -- LSP setup
      lspconfig.arduino_language_server.setup {
        cmd = {
          als,
          "-cli",
          cli,
          "-cli-config",
          cli_config,
          "-clangd",
          clangd,
          "-fqbn",
          "arduino:avr:uno", -- ← change if needed
        },
        filetypes = { "arduino", "ino" },
        root_dir = lspconfig.util.root_pattern(".git", "*.ino"),
      }
    end,
  },
}
