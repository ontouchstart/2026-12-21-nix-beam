{
  description = "BEAM (Erlang) Development Environment";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/master";
  };

  outputs = { self, nixpkgs }: {
    devShells.aarch64-darwin.default = let
      pkgs = import nixpkgs {
        system = "aarch64-darwin";
        config.allowUnfree = true;
      };

      in pkgs.mkShell {
        buildInputs = [ pkgs.beam28Packages.erlang ];

        shellHook = ''
          export LANG=C.UTF-8
          export ERL_AFLAGS="-kernel shell_history enabled"
        '';
      };
  };
}

