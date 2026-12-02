{
  inputs,
  pkgs,
  ...
}:
let
  self = inputs.self;
in
{
  environment.systemPackages = with pkgs; [
    browserpass
    kubectl
    kind
    minikube
    newman
    docker
    awscli2
    curl
  ];

  homebrew = {
    enable = true;
    taps = [
      "hashicorp/tap"
      "terraform-linters/tap"
    ];
    brews = [
      "gh"
      "qemu"
      "k9s"
      "jq"
      "python@3.14"
      "pinentry-mac"
      "spotify_player"
      "gnu-sed"
      "pass"
      "helm"
      "pipx"
      "postgresql@18"
      "fzf"
      "zoxide"
      "msodbcsql18"
      "mssql-tools"
      "direnv"
      "actionlint"
      "terragrunt"
      "hashicorp/tap/terraform"
      "hashicorp/tap/terraform-ls"
      "ripgrep"
      "fd"
      "node"
      {
        name = "colima";
        start_service = true;
      }
      "awscli-local"
      "uv"
      "nuget"
    ];

    casks = [
      "librewolf"
      "spotify"
      "cursor"
      "granola"
      "windows-app"
      "terraform-linters/tap/tflint"
    ];
  };
  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
    nerd-fonts.fira-code
    noto-fonts
    noto-fonts-cjk-sans
    noto-fonts-color-emoji
    liberation_ttf
    fira-code
    fira-code-symbols
    mplus-outline-fonts.githubRelease
    dina-font
    proggyfonts
    font-awesome
    powerline-fonts
    powerline-symbols
    fira-code
    fira-code-symbols
    liberation_ttf
  ];

  # Necessary for using flakes on this system.
  nix.settings.experimental-features = "nix-command flakes";

  # Enable alternative shell support in nix-darwin.
  # programs.fish.enable = true;

  # Set Git commit hash for darwin-version.
  system.configurationRevision = self.rev or self.dirtyRev or null;

  # Used for backwards compatibility, please read the changelog before changing.
  # $ darwin-rebuild changelog
  system.stateVersion = 6;
  system.primaryUser = "mfaqiri";
  security.pam.services.sudo_local = {
    enable = true;
    touchIdAuth = true;
  };

  # The platform the configuration will be used on.
  nixpkgs.hostPlatform = "aarch64-darwin";
  nixpkgs.config.allowUnfree = true;
}
