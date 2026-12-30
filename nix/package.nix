{ fetchFromGitHub, installShellFiles, lib, rustPlatform }:

rustPlatform.buildRustPackage rec {
  pname = "humus";
  version = "0.1.0-2894f8cf";

  src = fetchFromGitHub {
    owner = "RogerNavelsaker";
    repo = "humus";
    rev = "2894f8cf272045cecd1bcca0acad8740b49f5c61";
    hash = "sha256-gueOywoqTgHXKiuvKxSVrjez9yN8ljY5Fx/BCl6oC+4=";
  };

  cargoLock = {
    lockFile = ../Cargo.lock;
    outputHashes = {
      "rhizome-0.1.0" = "sha256-Cv6e01hy2xXwmja+JpKKeTEuHseG6DnguTrIMGAKiyI=";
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
