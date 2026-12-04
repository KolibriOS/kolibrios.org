{ pkgs ? import <nixpkgs> {} }: let
  pypkgs = pkgs.python3Packages;
in pkgs.mkShell {
  name = "kolibrios.org";

  buildInputs = with pypkgs; [
    python
    virtualenv
  ];

  shellHook = ''
    if [ ! -d "venv" ]; then
      python -m venv .venv
    fi

    source .venv/bin/activate

    if [ -f "requirements-dev.txt" ]; then
      pip install -r requirements-dev.txt
    fi
  '';

  LD_LIBRARY_PATH = "${pkgs.stdenv.cc.cc.lib}/lib";
}
