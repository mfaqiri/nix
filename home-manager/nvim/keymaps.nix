{ ... }: {
  programs.nvf.settings.vim = {
    autocomplete.nvim-cmp.mappings = {
      confirm = "<C-y>";
      next = "<C-j>";
      previous = "<C-k>";
    };

    keymaps = [
      # Surround with leader key instead
      {
        key = "<leader>tr";
        mode = "n";
        action = ''<cmd>lua vim.wo.relativenumber = not vim.wo.relativenumber; vim.notify(vim.wo.relativenumber and "Relative numbers ON" or "Relative numbers OFF", vim.log.levels.INFO)<CR>'';
        desc = "Toggle relative line numbers";
        silent = true;
      }
      {
        key = "<leader>sa";
        mode = "n";
        action = "<Plug>(nvim-surround-normal)";
        desc = "Surround add";
      }

      {
        key = "<leader>sd";
        mode = "n";
        action = "<Plug>(nvim-surround-delete)";
        desc = "Surround delete";
      }

      {
        key = "<leader>sc";
        mode = "n";
        action = "<Plug>(nvim-surround-change)";
        desc = "Surround change";
      }

      {
        key = "<leader>sa";
        mode = "v";
        action = "<Plug>(nvim-surround-visual)";
        desc = "Surround selection";
      }
      {
        key = "<leader>E";
        mode = "n";
        action = ":Ex<CR>";
        desc = "Open file exlorer";
      }

      {
        key = "J";
        mode = "v";
        action = ":m '>+1<CR>gv=gv";
        desc = "Move selected lines down";
      }

      {
        key = "K";
        mode = "v";
        action = ":m '<-2<CR>gv=gv";
        desc = "Move selected lines up";
      }

      {
        key = "J";
        mode = "n";
        action = "mzJ`z";
        desc = "Join line below, keep cursor position";
      }

      {
        key = "<C-d>";
        mode = "n";
        action = "<C-d>zz";
        desc = "Scroll half-page down, centered";
      }

      {
        key = "<C-u>";
        mode = "n";
        action = "<C-u>zz";
        desc = "Scroll half-page up, centered";
      }

      {
        key = "n";
        mode = "n";
        action = "nzzzv";
        desc = "Next search result, centered";
      }

      {
        key = "n";
        mode = "n";
        action = "Nzzzv";
        desc = "Previous search result, centered";
      }

      {
        key = "<leader>p";
        mode = "x";
        action = "\"_dP";
        desc = "Paste over selection without clobbering register";
      }

      {
        key = "<leader>y";
        mode = "n";
        action = "+y";
        desc = "Yank to system clipboard";
      }

      {
        key = "<leader>Y";
        mode = "n";
        action = "+Y";
        desc = "Yank line to system clipboard";
      }

      {
        key = "Q";
        mode = "n";
        action = "<nop>";
        desc = "Disable Ex mode";
      }

      {
        key = "<C-k>";
        mode = "n";
        action = "<cmd>cnext<CR>zz";
        desc = "Next quickfix item, centered";
      }

      {
        key = "<C-j>";
        mode = "n";
        action = "<cmd>cprev<CR>zz";
        desc = "Previous quickfix item, centered";
      }

      {
        key = "<leader>k";
        mode = "n";
        action = "<cmd>lnext<CR>zz";
        desc = "Next location-list item, centered";
      }

      {
        key = "<leader>j";
        mode = "n";
        action = "<cmd>lprev<CR>zz";
        desc = "Previous location-list item, centered";
      }

      {
        key = "<leader>rw";
        mode = "n";
        action = ":%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>";
        desc = "Replace word under cursor";
      }

      {
        key = "<leader>x";
        mode = "n";
        silent = true;
        action = "<cmd>!chmod +x %<CR>";
        desc = "Make current file executable";
      }

      {
        key = "<leader>ee";
        mode = "n";
        silent = true;
        action = "oif err != nil {<CR>}<Esc>Oreturn err<Esc>";
        desc = "Insert Go error-check snippet";
      }

      {
        key = "<leader>rc";
        mode = "n";
        silent = true;
        action = ":%so";
        desc = "Source/reload current file";
      }

      {
        key = "<leader>mm";
        mode = "n";
        action = "<cmd>MCPHub<CR>";
        desc = "Toggle MCPHub UI";
        silent = true;
      }

      {
        key = "<leader>ms";
        mode = "n";
        action = "<cmd>lua require('mcphub').start_hub()<CR>";
        desc = "Start MCP Hub";
        silent = true;
      }

      {
        key = "<leader>mr";
        mode = "n";
        action = "<cmd>lua require('mcphub').restart_hub()<CR>";
        desc = "Restart MCP Hub";
        silent = true;
      }

      {
        key = "<leader>mx";
        mode = "n";
        action = "<cmd>lua require('mcphub').stop_hub()<CR>";
        desc = "Stop MCP Hub";
        silent = true;
      }

      {
        key = "<leader>ml";
        mode = "n";
        action = "<cmd>lua require('mcphub').get_hub_instance():get_logs()<CR>";
        desc = "MCPHub logs";
        silent = true;
      }
    ];
  };
}
