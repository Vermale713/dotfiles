{
  pkgs,
  lib,
  ...
}:
let
  # Not in nixpkgs: build it from the rev in the old nvim-pack-lock.json.
  # First build will fail with the real hash; paste it over lib.fakeHash.
  sqliteviwer-nvim = pkgs.vimUtils.buildVimPlugin {
    pname = "sqliteviwer-nvim";
    version = "6c12cf5";
    src = pkgs.fetchFromGitHub {
      owner = "timwmillard";
      repo = "sqliteviwer.nvim";
      rev = "6c12cf588c387c81f85528e3bd61f7f1dfab3e88";
      hash = "sha256-wzd1uJHPzYfPGLqMAnwauQfELWOH8jGQ3yAifA0dKY0=";
    };
  };
in
{
  vim = {
    # ── Telescope (keymaps live in _plugin-keymaps.nix) ──────────────
    telescope = {
      enable = true;
      setupOpts.defaults.vimgrep_arguments = lib.mkForce [
        (lib.getExe pkgs.ripgrep)
        "--color=never"
        "--no-heading"
        "--with-filename"
        "--line-number"
        "--column"
        "--smart-case"
        "--hidden"
        "--glob=!.git/"
      ];
    };

    # ── Oil file explorer ───────────────────────────────────────────
    utility.oil-nvim = {
      enable = true;
      setupOpts = {
        default_file_explorer = true;
        columns = [ "icon" ];
        win_options = {
          wrap = false;
          signcolumn = "no";
          cursorcolumn = false;
          foldcolumn = "0";
          spell = false;
          list = true;
          conceallevel = 3;
          concealcursor = "nvic";
        };
        delete_to_trash = false;
        skip_confirm_for_simple_edits = false;
        prompt_save_on_select_new_entry = true;
        cleanup_delay_ms = 2000;
        lsp_file_methods = {
          enabled = true;
          timeout_ms = 1000;
          autosave_changes = false;
        };
        constrain_cursor = "editable";
        watch_for_changes = true;
        view_options = {
          show_hidden = false;
          # defined in luaConfigRC.oil-git-hidden below
          is_hidden_file = lib.generators.mkLuaInline "_G.oil_is_hidden_file";
        };
      };
    };

    # Hide gitignored files in oil (ported from the old editor.lua)
    luaConfigRC.oil-git-hidden = ''
      local function parse_output(proc)
        local result = proc:wait()
        local ret = {}
        if result.code == 0 then
          for line in vim.gsplit(result.stdout, "\n", { plain = true, trimempty = true }) do
            line = line:gsub("/$", "")
            ret[line] = true
          end
        end
        return ret
      end

      local function new_git_status()
        return setmetatable({}, {
          __index = function(self, key)
            local ignore_proc = vim.system(
              { "git", "ls-files", "--ignored", "--exclude-standard", "--others", "--directory" },
              { cwd = key, text = true }
            )
            local tracked_proc = vim.system(
              { "git", "ls-tree", "HEAD", "--name-only" },
              { cwd = key, text = true }
            )
            local ret = {
              ignored = parse_output(ignore_proc),
              tracked = parse_output(tracked_proc),
            }
            rawset(self, key, ret)
            return ret
          end,
        })
      end

      local git_status = new_git_status()

      -- clear the cache whenever oil refreshes
      local refresh = require("oil.actions").refresh
      local orig_refresh = refresh.callback
      refresh.callback = function(...)
        git_status = new_git_status()
        orig_refresh(...)
      end

      function _G.oil_is_hidden_file(name, bufnr)
        local dir = require("oil").get_current_dir(bufnr)
        if name == ".git" or name == ".." then
          return true
        end
        -- remote buffers (ssh etc): can't know git status
        if not dir then
          return false
        end
        local status = git_status[dir]
        if not status then
          return false
        end
        return status.ignored[name] == true
      end
    '';

    # ── Completion (blink.cmp) ──────────────────────────────────────
    autocomplete.blink-cmp = {
      enable = true;
      friendly-snippets.enable = true;
      mappings = {
        next = null;
        previous = null;
        confirm = null;
        complete = null;
        close = null;
        scrollDocsUp = null;
        scrollDocsDown = null;
      };
      setupOpts = {
        keymap = {
          "<C-n>" = [
            "select_next"
            "fallback_to_mappings"
          ];
          "<C-p>" = [
            "select_prev"
            "fallback_to_mappings"
          ];
          "<C-s>" = [
            "show"
            "fallback"
          ];
          "<Tab>" = [
            "select_and_accept"
            "snippet_forward"
            "fallback"
          ];
          "<C-d>" = [ "show_documentation" ];
        };
        cmdline = {
          keymap.preset = "super-tab";
          completion.menu.auto_show = lib.generators.mkLuaInline "function() return vim.fn.getcmdtype() == ':' end";
        };
        appearance.nerd_font_variant = "mono";
        completion = {
          documentation.auto_show = false;
          keyword.range = "full";
          trigger.show_in_snippet = false;
          menu = {
            auto_show = true;
            auto_show_delay_ms = 0;
          };
        };
        sources.default = [
          "lsp"
          "path"
          "snippets"
          "buffer"
        ];
      };
    };

    # ── Formatting (conform) ────────────────────────────────────────
    # Formatter binaries come from each project's devenv, not from here.
    formatter.conform-nvim = {
      enable = true;
      setupOpts = {
        default_format_opts.lsp_format = "never";
        formatters_by_ft = {
          lua = [ "stylua" ];
          typescript = [ "prettier" ];
          javascript = [ "prettier" ];
          rust = [ "rustfmt" ];
          zig = [ "zigfmt" ];
          toml = [ "taplo" ];
          json = [ "jq" ];
          just = [ "just" ];
          csharp = [ "csharpier" ];
          python = [ "black" ];
          sql = [ "sqlfmt" ];
        };
      };
    };

    # ── Plugins nvf has no module for ───────────────────────────────
    extraPackages = [ pkgs.lazygit ];

    extraPlugins = {
      lazygit = {
        package = pkgs.vimPlugins.lazygit-nvim;
      };

      overseer = {
        package = pkgs.vimPlugins.overseer-nvim;
        setup = "require('overseer').setup {}";
      };

      blink-indent = {
        package = pkgs.vimPlugins.blink-indent;
        setup = "require('blink.indent').setup {}";
      };

      no-neck-pain = {
        package = pkgs.vimPlugins.no-neck-pain-nvim;
        setup = ''
          vim.fn.mkdir(vim.fn.stdpath "data" .. "/notes", "p")
          require("no-neck-pain").setup {
            width = 100,
            buffers = {
              scratchPad = {
                enabled = true,
                pathToFile = vim.fn.stdpath "data" .. "/notes/scratchpad.norg",
              },
            },
          }
        '';
      };

      focus = {
        package = pkgs.vimPlugins.focus-nvim;
        setup = ''
          require("focus").setup {
            ui = {
              number = true,
              relativenumber = true,
              hybridnumber = true,
              absolutenumber_unfocussed = true,
              cursorline = true,
              cursorcolumn = false,
              colorcolumn = { enable = false, list = "+1" },
              signcolumn = true,
              winhighlight = false,
            },
          }
        '';
      };

      sqlite-viewer = {
        package = sqliteviwer-nvim;
        setup = "require('sqlite-viewer').setup()";
      };
    };
  };
}
