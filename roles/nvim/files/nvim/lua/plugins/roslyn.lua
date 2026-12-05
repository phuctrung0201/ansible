-- C# LSP: Roslyn (roslyn.nvim) instead of LazyVim's OmniSharp-based dotnet extra.
return {
  {
    "seblyng/roslyn.nvim",
    ft = { "cs", "razor" },
    dependencies = { "mason-org/mason.nvim" },
    opts = {
      extensions = {
        razor = { enabled = false },
      },
    },
    init = function()
      local dotnet = vim.fn.exepath("dotnet")
      local root = dotnet ~= "" and vim.fn.fnamemodify(vim.fn.resolve(dotnet), ":h:h") .. "/libexec" or nil
      local cmd_env = {
        Configuration = vim.env.Configuration or "Debug",
        TMPDIR = vim.env.TMPDIR and vim.fn.resolve(vim.env.TMPDIR) or nil,
      }
      if root then
        cmd_env.DOTNET_ROOT = root
        cmd_env.DOTNET_ROOT_ARM64 = root
      end

      vim.lsp.config("roslyn", {
        cmd_env = cmd_env,
        settings = {
          ["csharp|formatting"] = {
            dotnet_organize_imports_on_format = true,
          },
          ["csharp|completion"] = {
            dotnet_show_completion_items_from_unimported_namespaces = true,
            dotnet_show_name_completion_suggestions = true,
          },
          ["csharp|code_lens"] = {
            dotnet_enable_references_code_lens = true,
          },
        },
      })
    end,
  },
  {
    -- The `roslyn` package lives in the Crashdummyy registry.
    "mason-org/mason.nvim",
    opts = function(_, opts)
      opts.registries = {
        "github:mason-org/mason-registry",
        "github:Crashdummyy/mason-registry",
      }
      opts.ensure_installed = opts.ensure_installed or {}
      vim.list_extend(opts.ensure_installed, { "roslyn" })
    end,
  },
  {
    "nvim-treesitter/nvim-treesitter",
    opts = function(_, opts)
      opts.ensure_installed = opts.ensure_installed or {}
      vim.list_extend(opts.ensure_installed, { "c_sharp" })
    end,
  },
}
