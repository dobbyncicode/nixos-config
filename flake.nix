{
	inputs = {
		nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
		home-manager = {
			url = "github:nix-community/home-manager";
			inputs.nixpkgs.follows = "nixpkgs";
		};

	};

	outputs = { self, nixpkgs, home-manager, ... }: 
	let
		hostname = "DobbynciCode";
		username = "dobby";
	in {
		nixosConfigurations.${hostname} = nixpkgs.lib.nixosSystem {
			system = "x86_64-linux";

			specialArgs = {
				inherit hostname username;
			};

			modules = [
				./main-system-config.nix

				home-manager.nixosModules.home-manager {
					home-manager = {
						useGlobalPkgs = true;
						useUserPackages = true;
						users.${username} = import ./user/personal-config-files.nix;
						extraSpecialArgs = {
							inherit username;
						};
					};
				}
			];
		};
	};
}
