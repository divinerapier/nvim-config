return {
  {
    "saghen/blink.cmp",
    opts = function(_, opts)
      opts.keymap = opts.keymap or {}
      opts.keymap.preset = opts.keymap.preset or "enter"

      -- 保留 Vim 风格确认
      opts.keymap["<C-y>"] = { "select_and_accept" }

      -- Tab：补全可见时确认；snippet 内跳转；否则 AI 补全 / 正常缩进
      opts.keymap["<Tab>"] = {
        function(cmp)
          if cmp.snippet_active() then
            return cmp.snippet_forward()
          elseif cmp.is_visible() then
            return cmp.select_and_accept()
          end
        end,
        LazyVim.cmp.map({ "ai_nes", "ai_accept" }),
        "fallback",
      }

      -- Shift+Tab：补全可见时选上一项；snippet 内往回跳
      opts.keymap["<S-Tab>"] = {
        function(cmp)
          if cmp.snippet_active() then
            return cmp.snippet_backward()
          elseif cmp.is_menu_visible() then
            return cmp.select_prev()
          end
        end,
        "fallback",
      }
    end,
  },
}
