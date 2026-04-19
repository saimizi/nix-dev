{
  description = "My first Nix dev environment";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs =
    { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
    in
    {
      devShells.${system}.default = pkgs.mkShell {
        buildInputs = [
          # Core tools
          pkgs.coreutils
          pkgs.gnugrep
          pkgs.gnused
          pkgs.gawk
          pkgs.findutils
          pkgs.less
          pkgs.lesspipe

          # Dev tools
          pkgs.rustc
          pkgs.cargo
          pkgs.cmake
          pkgs.ninja
          pkgs.python312

          # C/C++ toolchain
          pkgs.clang
          pkgs.lldb
          pkgs.binutils   # objdump, readelf, nm, ar, strip, strings, addr2line, etc.
          pkgs.lld        # LLVM linker
          pkgs.cscope     # source code navigation
          pkgs.SDL2       # SDL2 development library
          pkgs.pkg-config
          pkgs.libevdev
        ];

        # Disable bashrc so pure shells don't crash
        shellHook = ''
          export BASH_ENV=/dev/null
        '';
      };
    };
}
