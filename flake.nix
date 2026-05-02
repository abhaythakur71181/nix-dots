{
  description = "NixOS Configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    rust-overlay = {
      url = "github:oxalica/rust-overlay";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    # For ASUS TUF laptop
    perfmode.url = "github:abhaythakur71181/perfmode";
    opencode-flake.url = "github:aodhanhayter/opencode-flake";
    skwd-wall.url = "github:liixini/skwd-wall";
  };

  outputs =
    { nixpkgs
    , home-manager
    , perfmode
    , opencode-flake
    , skwd-wall
    , ...
    }@inputs:
    let
      # Common system modules (shared across all configurations)
      commonModules = [
        # Core configuration
        ./configuration.nix
        ./hardware-configuration.nix

        # System configuration
        ./system/nix-settings.nix
        ./system/nixpkgs.nix
        ./system/gc.nix
        ./system/linux-kernel.nix
        ./system/swap.nix
        ./system/time.nix
        ./system/bootloader.nix

        # Hardware configuration
        ./hardware/nvidia.nix
        ./hardware/opengl.nix
        ./hardware/sound.nix
        ./hardware/usb.nix
        ./hardware/screen.nix
        ./hardware/bluetooth.nix

        # Display and desktop environments
        ./display/display-manager.nix
        ./display/theme.nix

        # Networking
        ./networking/networking.nix
        ./networking/mosh.nix
        ./networking/firewall.nix
        ./networking/open-ssh.nix

        # Security
        ./security/security-services.nix

        # System services
        ./services/services.nix

        # User configuration
        ./user/users.nix
        ./user/internationalisation.nix
        ./user/fonts.nix
        ./user/environment-variables.nix

        # Development tools
        ./development/programming-languages.nix
        ./development/lsp.nix
        ./development/rust.nix
        ./development/work.nix

        # Utilities
        ./utils/utils.nix
        ./utils/terminal-utils.nix
        ./utils/info-fetchers.nix

        # Virtualisation
        ./virtualisation/virtualisation.nix
      ];
    in
    {
      # Home Manager configurations for individual users (can be built separately)
      homeConfigurations = {
        tuf = home-manager.lib.homeManagerConfiguration {
          pkgs = nixpkgs.legacyPackages.x86_64-linux;
          extraSpecialArgs = { inherit inputs; };
          modules = [ ./home-manager/users/tuf.nix ];
        };
        pc = home-manager.lib.homeManagerConfiguration {
          pkgs = nixpkgs.legacyPackages.x86_64-linux;
          extraSpecialArgs = { inherit inputs; };
          modules = [ ./home-manager/users/pc.nix ];
        };
      };

      # NixOS configuration for TUF user (rebuilds system + only tuf's Home Manager)
      nixosConfigurations.tuf = nixpkgs.lib.nixosSystem {
        specialArgs = { inherit inputs; };
        modules = commonModules ++ [
          ./display/hyprland.nix
          home-manager.nixosModules.home-manager
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.extraSpecialArgs = { inherit inputs; };
            home-manager.backupFileExtension = "bck";
            # Only configure Home Manager for tuf user
            home-manager.users.tuf = import ./home-manager/users/tuf.nix;
          }
        ];
      };

      # NixOS configuration for PC user (rebuilds system + only pc's Home Manager)
      nixosConfigurations.pc = nixpkgs.lib.nixosSystem {
        specialArgs = { inherit inputs; };
        modules = commonModules ++ [
          ./display/hyprland.nix
          home-manager.nixosModules.home-manager
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.extraSpecialArgs = { inherit inputs; };
            home-manager.backupFileExtension = "bck";
            # Only configure Home Manager for pc user
            home-manager.users.pc = import ./home-manager/users/pc.nix;
          }
        ];
      };

      # Default configuration (includes all users)
      nixosConfigurations.default = nixpkgs.lib.nixosSystem {
        specialArgs = { inherit inputs; };
        modules = commonModules ++ [
          ./display/hyprland.nix
          home-manager.nixosModules.home-manager
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.extraSpecialArgs = { inherit inputs; };
            home-manager.backupFileExtension = "bck";
            # Configure Home Manager for all users
            home-manager.users.tuf = import ./home-manager/users/tuf.nix;
            home-manager.users.pc = import ./home-manager/users/pc.nix;
          }
        ];
      };
    };
}
