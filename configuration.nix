{config, pkgs, ...}:
{
  environment.systemPackages = with pkgs; [
    helix
    wget
    bun
    git
    nixfmt
    nixd
  ];

  programs.nix-ld.enable = true;
  programs.fish.enable = true;
  # Enable fish shell for the nixos user
  users.users.nixos = {
    shell = pkgs.fish;
  };

  # Enable experimental features
  nix.settings.experimental-features = [ "nix-command" "flakes" ];
}
