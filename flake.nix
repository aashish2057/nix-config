{
  description = "nix configuration by aashish2057";
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";

    t3code-nixpkgs = {
      url = "github:NixOS/nixpkgs/dc6ea0273c338051f4e9a3cbfc6f6525e1a04aa0";
      flake = false;
    };

    nix-darwin = {
      url = "github:nix-darwin/nix-darwin";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    mnw = {
      url = "github:Gerg-L/mnw";
    };

    nvim-nightly = {
      url = "github:nix-community/neovim-nightly-overlay";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    rex = {
      url = "https://pkgs.superlogical.com/rex/nix/snapshot.tar.gz";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nixvirt = {
      url = "https://flakehub.com/f/AshleyYakeley/NixVirt/*.tar.gz";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    bootvine = {
      url = "git+https://codeberg.org/wvhulle/bootvine";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    lookout = {
      url = "git+ssh://git@github.com/aashish2057/lookout";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    tree = {
      url = "git+ssh://git@github.com/aashish2057/tree";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = inputs @ {
    nixpkgs,
    home-manager,
    nix-darwin,
    self,
    mnw,
    nvim-nightly,
    rex,
    nixvirt,
    bootvine,
    lookout,
    tree,
    ...
  }: let
    systems = import ./lib/systems.nix {
      inherit nixpkgs home-manager nix-darwin self mnw nvim-nightly rex nixvirt bootvine lookout tree;
    };
  in {
    overlays.t3code = import ./pkgs/t3code inputs.t3code-nixpkgs.outPath;

    darwinConfigurations = {
      Aashishs-MacBook-Pro = systems.mkDarwinSystem {
        hostname = "aashishs-macbook-pro";
        username = "aashishsharma";
        system = "aarch64-darwin";
      };
    };

    nixosConfigurations = {
      nixos = systems.mkNixosSystem {
        hostname = "nixos";
        username = "aashishsharma";
        system = "x86_64-linux";
      };

      homeserver = systems.mkNixosSystem {
        hostname = "homeserver";
        username = "homelab";
        system = "x86_64-linux";
      };

      box = systems.mkNixosSystem {
        hostname = "box";
        username = "box";
        system = "x86_64-linux";
      };
    };
  };
}
