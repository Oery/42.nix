{ python3Packages, fetchFromGitHub, clang-tools }:

python3Packages.buildPythonPackage {
  pname = "c_formatter_42";
  version = "0.2.8";

  src = fetchFromGitHub {
    owner = "dawnbeen";
    repo = "c_formatter_42";
    rev = "v0.2.8";
    sha256 = "sha256-+9c8Ljz/x2Q6TNzR/mVgVAAIYUGSlXxnEUm2296NwpM=";
  };

  pyproject = true;
  doCheck = false;

  build-system = [
    python3Packages.setuptools
  ];

  propagatedBuildInputs = [
    clang-tools
  ];

  patches = [
    ../patches/use-system-clang-format.patch
  ];
}
