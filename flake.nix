{
  description = "ics-openconnect dev shell";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs =
    { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs {
        inherit system;
        config = {
          allowUnfree = true;
          android_sdk.accept_license = true;
        };
      };
      ndkVersion = "27.2.12479018"; # r27c
      android = pkgs.androidenv.composeAndroidPackages {
        includeNDK = true;
        ndkVersions = [ ndkVersion ];
      };
    in
    {
      devShells.${system}.default = pkgs.mkShell rec {
        ANDROID_HOME = "${android.androidsdk}/libexec/android-sdk";
        NDK = "${ANDROID_HOME}/ndk/${ndkVersion}";

        shellHook = ''
          unset PKG_CONFIG PKG_CONFIG_PATH
        '';

        packages = with pkgs; [
          android.androidsdk
          autoconf
          automake
          libtool
          pkg-config
          gettext
          m4
          gnumake
          nettle
          ant
        ];
      };
    };
}
