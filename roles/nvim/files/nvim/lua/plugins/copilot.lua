-- GitHub Copilot via the official github/copilot.vim (inline ghost-text suggestions).
-- Not the LazyVim ai.copilot extra (that one uses zbirenbaum/copilot.lua + blink-cmp-copilot).
return {
  {
    "github/copilot.vim",
    event = "InsertEnter",
    init = function()
      -- Keep <Tab> for blink.cmp / snippets; accept suggestions with <M-y> instead.
      vim.g.copilot_no_tab_map = true
      -- Use the language server bundled with the plugin instead of `npx` fetching it at
      -- runtime (slow first start, and an interrupted download leaves a broken npx cache).
      vim.g.copilot_npx_command = ""
      -- The server needs Node 22+. Find one automatically: mise's node 22 first (the default
      -- node there is 20), then whatever `node` is on PATH if it is new enough.
      local function find_node()
        if vim.fn.executable("mise") == 1 then
          local r = vim.system({ "mise", "where", "node@22" }, { text = true }):wait(2000)
          local dir = r.code == 0 and vim.trim(r.stdout or "") or ""
          if dir ~= "" and vim.fn.executable(dir .. "/bin/node") == 1 then
            return dir .. "/bin/node"
          end
        end
        local node = vim.fn.exepath("node")
        if node ~= "" then
          local v = vim.system({ node, "--version" }, { text = true }):wait(2000).stdout or ""
          if (tonumber(v:match("^v(%d+)")) or 0) >= 22 then
            return node
          end
        end
      end
      vim.g.copilot_node_command = find_node()
    end,
    config = function()
      -- Global on/off toggle (shows up in which-key with the other <leader>u toggles).
      Snacks.toggle({
        name = "Copilot",
        get = function()
          return vim.g.copilot_enabled ~= 0 and vim.g.copilot_enabled ~= false
        end,
        set = function(state)
          vim.cmd("Copilot " .. (state and "enable" or "disable"))
        end,
      }):map("<leader>uP")

      vim.keymap.set("i", "<M-y>", 'copilot#Accept("\\<CR>")', {
        expr = true,
        replace_keycodes = false,
        silent = true,
        desc = "Copilot accept",
      })
      vim.keymap.set("i", "<M-]>", "<Plug>(copilot-next)", { desc = "Copilot next" })
      vim.keymap.set("i", "<M-[>", "<Plug>(copilot-previous)", { desc = "Copilot previous" })
      vim.keymap.set("i", "<M-w>", "<Plug>(copilot-accept-word)", { desc = "Copilot accept word" })
    end,
  },
}
