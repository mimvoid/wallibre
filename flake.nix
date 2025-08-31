{
  description = "Development environment for Wallibre.";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs =
    { self, nixpkgs, ... }:
    let
      allSystems = nixpkgs.lib.genAttrs nixpkgs.lib.platforms.all;
      toSystems = passPkgs: allSystems (system: passPkgs (import nixpkgs { inherit system; }));
    in
    {
      devShells = toSystems (
        pkgs:
        let
          backendPkgs = with pkgs; [
            go
            gopls
            go-tools
          ];

          frontendPkgs = with pkgs; [
            lightningcss
          ];
        in
        {
          default = pkgs.mkShell {
            nativeBuildInputs = backendPkgs;
            buildInputs = frontendPkgs;
          };

          backend = pkgs.mkShell {
            nativeBuildInputs = backendPkgs;
          };

          frontend = pkgs.mkShell {
            buildInputs = frontendPkgs;
          };
        }
      );
    };
}
