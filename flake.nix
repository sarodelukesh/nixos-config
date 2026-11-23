{
  description = "NixOS, full power";
  
  inputs = {
      nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
      home-manager = {
          url = "github:nix-community/home-manager";
          inputs.nixpkgs.follows = "nixpkgs";
      };
      zen-browser = {
        url = "github:0xc000022070/zen-browser-flake";
        inputs.nixpkgs.follows = "nixpkgs";
      };
	#      umbriel = {
	#        url = "github:noctalia-dev/umbriel"; 
	# inputs.nixpkgs.follows = "nixpkgs";
	#      };
  };


  outputs = { self, nixpkgs, home-manager, zen-browser, ...}@inputs: {
      nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
          system = "x86_64-linux";
	  specialArgs = { inherit inputs; };
          modules = [
              ./configuration.nix
              home-manager.nixosModules.home-manager
              {
                  home-manager = {
                      useGlobalPkgs = true;
                      useUserPackages = true;
                      users.lukesh = import ./home.nix;
                      backupFileExtension = "backup";
                  };
              }
          ];
      };
  };


}
