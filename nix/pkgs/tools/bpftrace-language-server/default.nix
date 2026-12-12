{
  lib,
  rustPlatform,
  fetchFromGitHub,
}:
rustPlatform.buildRustPackage rec {
  pname = "bpftrace-language-server";
  version = "0.1.0";

  src = fetchFromGitHub {
    owner = "sgruszka";
    repo = "bpftrace-language-server";
    rev = "v${version}";
    hash = "sha256-jzwwefTB/jTE3hjFVHwsSrSCAzLif26xvMhri99KlXA=";
  };

  postPatch = ''
    cp ${./Cargo.lock} Cargo.lock
  '';

  cargoLock = {
    lockFile = ./Cargo.lock;
  };

  doCheck = false;
}
