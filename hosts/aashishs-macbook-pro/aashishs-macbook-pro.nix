{...}: {
  imports = [
    ../../modules/common/zsh.nix
    ../../modules/common/ghostty.nix
    ../../modules/common/ssh.nix
  ];

  profiles.desktop.enable = true;

  agents = {
    claude = true;
    codex = true;
  };
}
