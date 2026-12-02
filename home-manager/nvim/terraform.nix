{ pkgs, ... }:
{
  programs.nvf.settings.vim = {
    # 1. LSP — HashiCorp's official terraform-ls, same pattern you already
    #    use for gdscript/arduino_language_server in languages.nix
    lsp.servers.terraformls = {
      package = pkgs.terraform-ls;
      cmd = [
        "${pkgs.terraform-ls}/bin/terraform-ls"
        "serve"
      ];
      filetypes = [
        "terraform"
        "terraform-vars"
      ];
      rootMarkers = [
        ".git"
      ];
    };
    # 2. Treesitter grammars — not pulled in automatically since there's
    #    no `languages.terraform` module to do it for you
    treesitter.grammars = with pkgs.vimPlugins.nvim-treesitter.grammarPlugins; [
      terraform
      hcl
    ];

    # 4. Formatting — `terraform_fmt` / `terragrunt_hclfmt` are built-in
    #    conform.nvim formatters, no extra Lua needed
    formatter.conform-nvim = {
      enable = true;
      setupOpts.formatters_by_ft = {
        terraform = [ "terraform_fmt" ];
        "terraform-vars" = [ "terraform_fmt" ];
        hcl = [ "terragrunt_hclfmt" ];
      };
    };

    # 5. Linting — tflint / terraform validate via nvim-lint.
    #    No dedicated nvf module for nvim-lint exists yet, so wire it in
    #    the same way you already do for mcphub/nvim-ufo under extraPlugins.
    extraPlugins = with pkgs.vimPlugins; {
      nvim-lint = {
        package = nvim-lint;
        setup = ''
          local lint = require("lint")
          lint.linters_by_ft = lint.linters_by_ft or {}
          lint.linters_by_ft.terraform = { "tflint" }
          lint.linters_by_ft["terraform-vars"] = { "tflint" }

          vim.api.nvim_create_autocmd({ "BufWritePost" }, {
            pattern = { "*.tf", "*.tfvars", "*.hcl" },
            callback = function()
              lint.try_lint()
            end,
          })
        '';
      };
    };

    extraPackages = with pkgs; [
      terraform # gives you `terraform fmt`/`validate` on $PATH, which terraform_fmt/terraform-ls shell out to
      terragrunt # needed for terragrunt_hclfmt
      tflint
    ];
  };
}
