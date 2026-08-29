# MLX dependencies for graphics projects
# Uncomment the import in flake.nix to include these

{ pkgs }:

with pkgs; [
  # X11 core libraries
  xorg.libX11
  xorg.libXext
  xorg.libXpm
  xorg.libXrandr
  xorg.libXrender
  xorg.libXinerama
  xorg.libXcursor
  xorg.libXi
  xorg.libXfixes

  # Additional X11 utilities
  xorg.xorgproto
  xorg.libxcb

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
]