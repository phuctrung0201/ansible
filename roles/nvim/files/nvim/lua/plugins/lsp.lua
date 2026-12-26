-- Languages not covered by a LazyVim extra: bash and fish.
-- (lua_ls ships with LazyVim; go/rust/python/typescript/json/zig/markdown come from extras;
--  C# is in roslyn.lua.)
-- Returns the directory of the v2 golangci-lint config above path, or nil when golangci-lint
-- is not installed or the repo has no v2 config. `golangci-lint fmt` exists only in v2.
local function golangci_config(path)
  if vim.fn.executable("golangci-lint") == 0 then
    return nil
  end
  local names = { ".golangci.yml", ".golangci.yaml", ".golangci.toml", ".golangci.json" }
  local dir = vim.fs.root(path, names)
  if not dir then
    return nil
  end
  for _, name in ipairs(names) do
    local file = io.open(dir .. "/" .. name)
    if file then
      local text = file:read("*a")
      file:close()
      return text:match("version[\"']?%s*[:=]%s*[\"']?2") and dir or nil
    end
  end
end

return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        bashls = { filetypes = { "sh", "zsh", "bash" } },
        fish_lsp = {},
      },
    },
  },
  {
    "mason-org/mason.nvim",
    opts = function(_, opts)
      opts.ensure_installed = opts.ensure_installed or {}
      vim.list_extend(opts.ensure_installed, { "shellcheck", "shfmt" })
    end,
  },
  {
    "stevearc/conform.nvim",
    opts = {
      formatters = {
        -- Formats Go with the repo's own formatters block (gofumpt, goimports, golines).
        golangci_fmt = {
          command = "golangci-lint",
          args = { "fmt", "--stdin" },
          stdin = true,
          cwd = function(_, ctx)
            return golangci_config(ctx.dirname)
          end,
          condition = function(_, ctx)
            return golangci_config(ctx.dirname) ~= nil
          end,
        },
      },
      formatters_by_ft = {
        sh = { "shfmt" },
        -- Falls back to the LazyVim default when golangci-lint v2 or the repo config is missing.
        go = function(bufnr)
          if golangci_config(vim.api.nvim_buf_get_name(bufnr)) then
            return { "golangci_fmt" }
          end
          return { "goimports", "gofumpt" }
        end,
      },
    },
  },
  {
    "mfussenegger/nvim-lint",
    opts = { linters_by_ft = { sh = { "shellcheck" }, bash = { "shellcheck" } } },
  },
}
