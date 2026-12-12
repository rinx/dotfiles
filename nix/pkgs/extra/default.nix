{
  pkgs,
  ...
}@inputs:
let
  google-cloud-sdk-with-components =
    with pkgs.google-cloud-sdk;
    withExtraComponents (
      with components;
      [
        beta
        bq
        core
        gcloud-crc32c
        gsutil
        gke-gcloud-auth-plugin
      ]
    );

  org-search-utils = pkgs.callPackage ../tools/org-search-utils { };

  custom-pkgs = [
    google-cloud-sdk-with-components
    inputs.fennel-ls
    inputs.rq
    # NOTE: cannot build while python-dlinfo is marked as broken on darwin
    # https://github.com/NixOS/nixpkgs/blob/ebc08544afa77957cc348ba72dc490ec73b87f68/pkgs/development/python-modules/dlinfo/default.nix#L34
    # org-search-utils
  ];

  os-specific-pkgs =
    if pkgs.stdenv.hostPlatform.isDarwin then
      [
        pkgs.pngpaste
      ]
    else
      with pkgs;
      [
        bcc
        bpftools
        bpftrace
        chromium

        inputs.bpftrace-language-server
      ];
in
with pkgs;
[
  ## tools
  awscli2
  conftest
  cue
  duckdb
  lazygit
  mcat
  pandoc
  pass
  passExtensions.pass-otp

  ## languages
  buf
  protobuf
  typescript
  typst

  ## LSP / DAP / Linter / Formatter
  clj-kondo
  clojure-lsp
  cuelsp
  delve
  gopls
  harper
  marksman
  regal
  tinymist
  zizmor

  ## LLM
  llm-agents.claude-code
  ollama
]
++ custom-pkgs
++ os-specific-pkgs
