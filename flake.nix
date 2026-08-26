{
  # Follows the house pattern from github.com/gignsky/council
  # (flake-utils + nixos-unstable, devShell with a shellHook cheat-sheet),
  # via gignsky/kottonmouth: the dev shell carries Node because this site
  # is an Astro build.
  description = "Fuckin' Philosophers -- philosophy papers, Astro, fully static";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
      in
      {
        devShells.default = pkgs.mkShell {
          packages = with pkgs; [
            nodejs_22
            git
          ];

          shellHook = ''
            echo "Fuckin' Philosophers dev shell"
            echo "  npm install          -- install dependencies"
            echo "  npm run dev          -- dev server on http://localhost:4321"
            echo "  npm run build        -- static build into dist/"
            echo "  npm run preview      -- serve the production build"
          '';
        };

        # Serve the production build, matching council's `nix run` behaviour.
        apps.default = {
          type = "app";
          program = toString (pkgs.writeShellScript "serve-site" ''
            if [ ! -d dist ]; then
              echo "dist/ not found -- run 'npm run build' first" >&2
              exit 1
            fi
            exec ${pkgs.python3}/bin/python3 -m http.server 8080 --directory dist
          '');
        };
      });
}
