{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs =
    {
      self,
      nixpkgs,
      flake-utils,
    }:
    flake-utils.lib.eachDefaultSystem (
      system:
      let
        pkgs = import nixpkgs { inherit system; };

        norminette = pkgs.callPackage ./pkgs/norminette.nix { };
        c_formatter_42 = pkgs.callPackage ./pkgs/c_formatter_42.nix { };
        mlxDependencies = pkgs.callPackage ./pkgs/mlx-deps.nix { };
      in
      {
        packages = {
          norminette = norminette;
          c_formatter_42 = c_formatter_42;
        };

        apps = {
          norminette = {
            type = "app";
            program = "${norminette}/bin/norminette";
          };
          c_formatter_42 = {
            type = "app";
            program = "${c_formatter_42}/bin/c_formatter_42";
          };
        };

        devShells.default = pkgs.mkShell {
          name = "42";

          packages = [
            pkgs.inotify-tools
            pkgs.bear
            pkgs.git
            pkgs.gcc

            pkgs.gnumake
            pkgs.valgrind-light
            pkgs.libbsd
            pkgs.man-db
            pkgs.man-pages
            pkgs.man-pages-posix

            # Testing
            pkgs.criterion

            # Required by Minishell
            pkgs.readline

            # MiniLibX (https://github.com/42Paris/minilibx-linux)
            pkgs.minilibx

            norminette
            c_formatter_42

            # Fix a weird escaping issue when running bash
            # see https://github.com/NixOS/nixpkgs/issues/59209
            pkgs.bashInteractive

            # mlxDependencies
          ];

          nativeBuildInputs = with pkgs; [
            # X11 core libraries
            libx11
            libxext
            libxpm
            libxrandr
            libxrender
            libxinerama
            libxcursor
            libxi
            libxfixes

            # Additional X11 utilities
            xorgproto
            libxcb

            # Graphics libraries
            mesa
            libGL
            libGLU
            glfw
            glew

            # Compression and utilities
            zlib
            libbsd

            # Build tools
            pkg-config
            gnumake
            cmake
          ];

          # Nix have more warnings than 42, this will disable them
          NIX_CFLAGS_COMPILE = "-U_FORTIFY_SOURCE";
        };
      }
    );
}
