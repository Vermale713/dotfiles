_: {
  vim.luaConfigPost = ''
    vim.lsp.config("*", {
      capabilities = {
        workspace = {
          didChangeWatchedFiles = {
            dynamicRegistration = true,
          },
        },
      },
    })

    local raw = vim.env.NVIM_DEVENV
    if raw and raw ~= "" then
      local ok, cfg = pcall(vim.json.decode, raw)
      if ok then
        for name, server in pairs(cfg.lsp or {}) do
          vim.lsp.config(name, server)
          vim.lsp.enable(name)
        end
        vim.api.nvim_create_autocmd("VimEnter", {
          once = true,
          callback = function()
            local has, conform = pcall(require, "conform")
            if has then
              for name, formatter in pairs(cfg.formatterDefinitions or {}) do
                if formatter.root_markers then
                  formatter.cwd = require("conform.util").root_file(formatter.root_markers)
                  formatter.root_markers = nil
                end
                conform.formatters[name] = formatter
              end
              for ft, fmts in pairs(cfg.formatters or {}) do
                conform.formatters_by_ft[ft] = fmts
              end
            end
          end,
        })
      end
    end
  '';
}
