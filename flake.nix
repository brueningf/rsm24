{
  description = "rsm24 — Toit / Jaguar ESP32";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
  };

  outputs = {nixpkgs, ...}: let
    systems = ["aarch64-darwin" "x86_64-darwin" "x86_64-linux" "aarch64-linux"];
    forAllSystems = f: nixpkgs.lib.genAttrs systems (system: f nixpkgs.legacyPackages.${system});
  in {
    devShells = forAllSystems (pkgs: {
      default = pkgs.mkShell {
        packages = with pkgs; [
          cmake
          ninja
          git
          go
          esptool
          just
        ];

        shellHook = ''
          if ! command -v jag >/dev/null 2>&1; then
            echo "Note: 'jag' (Jaguar) not found in PATH."
          fi
        '';
      };
    });

    formatter = forAllSystems (pkgs: pkgs.nixfmt-rfc-style);
  };
}
