{
  description = "oschrenk.dev - personal site built with zola";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";

  outputs =
    { nixpkgs, ... }:
    let
      systems = [
        "aarch64-darwin"
        "aarch64-linux"
        "x86_64-linux"
      ];
      forAllSystems = f: nixpkgs.lib.genAttrs systems (system: f nixpkgs.legacyPackages.${system});
    in
    {
      devShells = forAllSystems (pkgs: {
        default = pkgs.mkShell {
          packages = [
            pkgs.zola
          ]
          ++ pkgs.lib.optional pkgs.stdenv.hostPlatform.isDarwin (
            pkgs.runCommand "bsd-sed" { } "mkdir -p $out/bin; ln -s /usr/bin/sed $out/bin/sed"
          );
        };
      });
    };
}
