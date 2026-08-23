{ inputs, ... }:
{
  perSystem =
    { config, pkgs, ... }:
    let
      themeSrc = inputs.hugo-theme-booklet;
    in
    {
      packages.theme = pkgs.runCommand "hugo-theme-booklet" { } ''
        mkdir -p $out
        cp -r ${themeSrc}/. $out/
      '';

      packages.site = pkgs.stdenv.mkDerivation {
        pname = "jokamachi-systems";
        version = "1.0.0";

        src = pkgs.lib.cleanSource inputs.self;

        nativeBuildInputs = [ pkgs.hugo ];

        buildPhase = ''
          mkdir -p themes
          ln -s ${themeSrc} themes/hugo-theme-booklet
          hugo --minify
        '';

        installPhase = ''
          cp -r public $out
        '';

        meta = with pkgs.lib; {
          description = "The site for https://jokamachi.systems";
          homepage = "https://jokamachi.systems";
          platforms = platforms.all;
        };
      };

      packages.default = config.packages.site;
    };
}
