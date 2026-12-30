{ fetchFromGitHub, installShellFiles, lib, rustPlatform }:

rustPlatform.buildRustPackage rec {
  pname = "humus";
  version = "0.1.0-4f3a1d96";

  src = fetchFromGitHub {
    owner = "RogerNavelsaker";
    repo = "humus";
    rev = "4f3a1d962c66a178a16032b7fa04b2f630273b7a";
    hash = "sha256-fxuXxt/alhYXg8p8fhG5HcPOe7pSxgRIdCqwJsDO1lI=";
  };

  cargoLock = {
    lockFile = ../Cargo.lock;
    outputHashes = {
      "rhizome-0.1.0" = "sha256-iX8CoDtyl94+D9LRquoqvUvVm8HzI/0nXltDaSJVNyo=";
    };
  };

  cargoBuildFlags = [ "--bin" "humus" ];
  doCheck = false;

  nativeBuildInputs = [ installShellFiles ];

  postInstall = ''
    "$out/bin/humus" completions bash > humus.bash
    "$out/bin/humus" completions zsh > _humus
    "$out/bin/humus" completions fish > humus.fish
    installShellCompletion --cmd humus \
      --bash humus.bash \
      --zsh _humus \
      --fish humus.fish
  '';

  meta = with lib; {
    description = "Global $HOME cross-repo memory and todo CLI over Markdown, JSONL, and rhizome";
    homepage = "https://github.com/RogerNavelsaker/humus";
    license = licenses.mit;
    mainProgram = "humus";
    platforms = platforms.linux ++ platforms.darwin;
  };
}
