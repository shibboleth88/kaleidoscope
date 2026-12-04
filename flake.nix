{
  description = "kaleidoscope — 3-D bigraphical reactive system editor (web/) + MAPK Python prototype";

  # Usage:
  #   nix develop            # or `direnv allow` (the .envrc already says `use flake`)
  #   cd web && npm ci && npm run dev
  #   cd web && npm test
  #   uv sync && uv run kaleidoscope   # Python prototype (needs ../process-bigraph)

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = import nixpkgs { inherit system; };
        python = pkgs.python312; # pyproject: >=3.11,<3.13
      in {
        devShells.default = pkgs.mkShell {
          packages = [
            pkgs.nodejs_22
            python
            pkgs.uv
          ];

          # uv: use the nix Python rather than downloading its own (which won't run on NixOS).
          UV_PYTHON = "${python}/bin/python3";
          UV_PYTHON_DOWNLOADS = "never";

          shellHook = ''
            # numpy/matplotlib wheels need libstdc++ and zlib at runtime.
            export LD_LIBRARY_PATH="${pkgs.lib.makeLibraryPath [ pkgs.stdenv.cc.cc.lib pkgs.zlib ]}''${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"
            echo "kaleidoscope dev shell — node $(node --version), $(python3 --version)"
          '';
        };

        formatter = pkgs.nixfmt-rfc-style;
      });
}
