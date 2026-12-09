{
  description = "Gate development shell";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/e8be7818e19ada32105a8af937a6a473b38167ca";

  outputs = { nixpkgs, ... }:
    let
      systems = [ "x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin" ];
    in {
      devShells = nixpkgs.lib.genAttrs systems (system:
        let
          pkgs = nixpkgs.legacyPackages.${system};
          beam = pkgs.beam.packages.erlang_29;
        in {
          default = pkgs.mkShell {
            packages = [
              pkgs.git
              pkgs.gnumake
              pkgs.pkg-config
              pkgs.postgresql_18
              beam.elixir_1_20
              beam.hex
              beam.rebar3
            ];

            shellHook = ''
              # Keep build paths and tool homes from other project shells out of Gate.
              unset MIX_BUILD_PATH MIX_BUILD_ROOT MIX_DEPS_PATH MIX_HOME HEX_HOME
              export ERL_LIBS="${beam.hex}/lib/erlang/lib"
              export MIX_REBAR3="$(command -v rebar3)"
            '';
          };
        });
    };
}
