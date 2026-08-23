{ inputs, self, ... }:
{
  imports = [ inputs.devshell.flakeModule ];

  perSystem =
    { config, pkgs, ... }:
    let
      themeSrc = inputs.hugo-theme-booklet;

      justMotd = builtins.readFile (
        pkgs.runCommand "just-motd"
          {
            nativeBuildInputs = [
              pkgs.just
              pkgs.jq
            ];
          }
          ''
            cd ${self}
            just --dump --dump-format=json | jq -r '
              .recipes | to_entries |
              map({
                cmd: "\(.key)\(.value.parameters | map(" <\(.name)>") | join(""))",
                doc: (.value.doc // "")
              }) |
              (map(.cmd | length) | max) as $w |
              map("  \(.cmd)\(" " * ($w - (.cmd | length)))\(if .doc != "" then " — \(.doc)" else "" end)") |
              .[]
            ' > $out
          ''
      );
    in
    {
      devshells.default = {
        packages = [
          pkgs.hugo
          pkgs.just
          config.treefmt.build.wrapper
        ];

        devshell.startup.theme-symlink.text = ''
          mkdir -p themes
          ln -snf ${themeSrc} themes/hugo-theme-booklet
        '';

        devshell.motd = ''
          {202}🔨 just commands{reset}

          ${justMotd}
        '';
      };
    };
}
