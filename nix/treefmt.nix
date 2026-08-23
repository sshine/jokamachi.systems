{ inputs, lib, ... }:
{
  imports = [ inputs.treefmt-nix.flakeModule ];
  perSystem = _: {
    treefmt = {
      projectRootFile = "flake.nix";

      programs.nixfmt.enable = true;
      programs.prettier.enable = true;

      # Hugo HTML templates contain Go template actions; prettier mangles or
      # refuses to parse them. Force prettier's include list to omit *.html.
      settings.formatter.prettier.includes = lib.mkForce [
        "*.css"
        "*.js"
        "*.json"
        "*.jsx"
        "*.md"
        "*.mdx"
        "*.scss"
        "*.ts"
        "*.tsx"
        "*.yaml"
        "*.yml"
      ];
    };
  };
}
