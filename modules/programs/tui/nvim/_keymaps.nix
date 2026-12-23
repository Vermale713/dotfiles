{
  vim = {
    globals.mapleader = " ";

    luaConfigRC.write-aliases = ''
      for _, alias in ipairs({ "W", "Wa", "WA", "Wq", "WQ", "Wqa", "WQa", "WQA" }) do
        vim.keymap.set("ca", alias, function()
          if vim.fn.getcmdtype() == ":" and vim.fn.getcmdline() == alias then
            return alias:lower()
          end
          return alias
        end, { expr = true })
      end
    '';

    keymaps = [
      {
        key = "<leader>pv";
        mode = "n";
        silent = true;
        action = "<cmd>Ex<cr>";
        desc = "Open netrw Explorer";
      }
      {
        key = "<leader>od";
        mode = "n";
        silent = true;
        action = "<cmd>lua vim.diagnostic.open_float()<cr>";
        desc = "Open diagnostics";
      }
      {
        key = "gd";
        mode = "n";
        silent = true;
        action = "<cmd>lua vim.lsp.buf.definition()<cr>";
        desc = "GOTO definition";
      }
      {
        key = "gD";
        mode = "n";
        silent = true;
        action = "<cmd>lua vim.lsp.buf.declaration()<cr>";
        desc = "GOTO declaration";
      }
      # Window Splits
      {
        key = "<A-v>";
        mode = "n";
        silent = true;
        action = "<C-w>v";
        desc = "Split pane vertically";
      }
      {
        key = "<A-s>";
        mode = "n";
        silent = true;
        action = "<C-w>s";
        desc = "Split pane horizontally";
      }
      {
        key = "<A-h>";
        mode = "n";
        silent = true;
        action = "<C-w>h";
        desc = "Go to the left pane";
      }
      {
        key = "<A-j>";
        mode = "n";
        silent = true;
        action = "<C-w>j";
        desc = "Go to the bottom pane";
      }
      {
        key = "<A-k>";
        mode = "n";
        silent = true;
        action = "<C-w>k";
        desc = "Go to the top pane";
      }
      {
        key = "<A-l>";
        mode = "n";
        silent = true;
        action = "<C-w>l";
        desc = "Go to the right pane";
      }
      # Buffers
      {
        key = "<Tab>";
        mode = "n";
        silent = true;
        action = "<cmd>bn<cr>";
        desc = "Go to the next active buffer";
      }
      {
        key = "<S-Tab>";
        mode = "n";
        silent = true;
        action = "<cmd>bp<cr>";
        desc = "Go to the previous active buffer";
      }
      {
        key = "<leader>bd";
        mode = "n";
        silent = true;
        lua = true;
        action = ''
                    function() 
          	local currentBuffer = vim.api.nvim_get_current_buf()
          	local alternateBuffer = vim.fn.bufnr "#"

          	if alternateBuffer > 0 and vim.api.nvim_buf_is_valid(alternateBuffer) then
          		vim.cmd.buffer(alternateBuffer)
          	else
          		vim.cmd.enew()
          	end

          	vim.api.nvim_buf_delete(currentBuffer, {})
                    end
        '';
        desc = "Delete the current buffer";
      }
      # Folds
      {
        key = "fs";
        mode = "n";
        silent = true;
        action = "za";
        desc = "Toggle fold under the cursor";
      }
      {
        key = "foa";
        mode = "n";
        silent = true;
        action = "zR";
        desc = "Open all folds";
      }
      {
        key = "fca";
        mode = "n";
        silent = true;
        action = "zM";
        desc = "Close all folds";
      }
      # Comments
      {
        key = "q";
        mode = "n";
        silent = true;
        action = "gcc";
        noremap = false;
        desc = "Toggle comment";
      }
      {
        key = "q";
        mode = "v";
        silent = true;
        action = "gc";
        noremap = false;
        desc = "Toggle comment";
      }
    ];
  };
}
