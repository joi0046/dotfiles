{
  description = "joi0046 dotfile";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixpkgs-unstable";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nix-hazkey = {
      url = "github:aster-void/nix-hazkey";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nix-meltype = {
      url = "github:aster-void/nix-meltype";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    zen-browser = {
      url = "github:0xc000022070/zen-browser-flake";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.home-manager.follows = "home-manager";
    };

    nixgl = {
      url = "github:nix-community/nixGL";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    system-manager = {
      url = "github:numtide/system-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    inputs@{
      nixpkgs,
      home-manager,
      system-manager,
      ...
    }:
    let
      system = "x86_64-linux";
      # 自分の環境に合わせて変更するのは username（clone 先が違う場合のみ dotfilesDir）
      username = "joi0046";
      homeDirectory = "/home/${username}";
      dotfilesDir = "${homeDirectory}/work/dotfiles";
      pkgs = nixpkgs.legacyPackages.${system};
    in
    {
      homeConfigurations.${username} = home-manager.lib.homeManagerConfiguration {
        inherit pkgs;

        extraSpecialArgs = {
          inherit
            inputs
            username
            homeDirectory
            dotfilesDir
            ;
        };

        modules = [ ./hosts/arch-linux/home ];
      };

      systemConfigs.default = system-manager.lib.makeSystemConfig {
        specialArgs = {
          inherit inputs username;
          hostSystem = system;
        };

        modules = [ ./hosts/arch-linux/system ];
      };

      checks.${system} = {
        statix =
          pkgs.runCommand "statix-check"
            {
              nativeBuildInputs = [ pkgs.statix ];
            }
            ''
              cd ${./.}
              statix check .
              touch $out
            '';

        deadnix =
          pkgs.runCommand "deadnix-check"
            {
              nativeBuildInputs = [ pkgs.deadnix ];
            }
            ''
              deadnix --fail ${./.}
              touch $out
            '';
      };
      devShells.${system}.default = pkgs.mkShell {
        packages = with pkgs; [
          # Language server
          nixd

          # Formatter
          nixfmt

          # Lint
          statix
          deadnix

          # Utilities
          nvd
          nix-tree
        ];
      };
    };
}
