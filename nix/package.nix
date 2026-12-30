{ fetchFromGitHub, installShellFiles, lib, rustPlatform }:

rustPlatform.buildRustPackage rec {
  pname = "humus";
  version = "0.1.0-712025ea";

  src = fetchFromGitHub {
    owner = "RogerNavelsaker";
    repo = "humus";
    rev = "712025ea17be12a41f00b23121201cec7a931d41";
    hash = "sha256-9grIt5yoE/QoxqOlLvzEbtugLuxMo6WwpX1TmhfKwF0=";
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
