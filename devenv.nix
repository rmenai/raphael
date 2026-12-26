{ pkgs, ... }: {
  packages = with pkgs; [
    just
    cargo-nextest
    cargo-deny
    cargo-hack
  ];

  languages = {
    rust = {
      enable = true;
      toolchainFile = ./rust-toolchain.toml;
      mold.enable = true;
    };
  };

  git-hooks.hooks = {
    commitizen.enable = true;

    trim-trailing-whitespace.enable = true;
    end-of-file-fixer.enable = true;
    check-merge-conflicts.enable = true;

    rustfmt.enable = true;
    clippy.enable = true;
  };
}
