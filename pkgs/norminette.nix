{ python3Packages, fetchFromGitHub }:

python3Packages.buildPythonPackage {
  pname = "norminette";
  version = "3.3.51";

  src = fetchFromGitHub {
    owner = "42school";
    repo = "norminette";
    rev = "3.3.51";
    sha256 = "sha256-JpWziUKZPOD+AwiYeHR7e0B9l3XKNNp+XQkZEvynKGY=";
  };

  pyproject = true;
  doCheck = false;

  build-system = [
    python3Packages.setuptools
  ];

  propagatedBuildInputs = [];
}
