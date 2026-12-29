{...}: {
  imports = [
    ../../modules/common/zsh.nix
    ../../modules/common/ssh.nix
  ];

  profiles.desktop.enable = true;

  agents = {
    antigravity = true;
    codex = true;
    pi = true;
  };
}
