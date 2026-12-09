_: {
  flake.modules.homeManager.ai = { inputs, pkgs, ... }: {
    programs.opencode = {
      enable = true;
      enableMcpIntegration = true;
      extraPackages = with pkgs; [
        lsof
        nodejs
        ripgrep
        uv
      ];
      settings = {
        plugin = [ "superpowers@git+https://github.com/obra/superpowers.git" ];
        skills.paths = [ (inputs.slop + "/skills") ];
        permission = {
          edit = "allow";
          bash = "allow";
          webfetch = "allow";
          external_directory = "allow";
        };
      };
    };

    programs.mcp = {
      enable = true;
      servers = {
        donsetch = {
          command = pkgs.lib.getExe' pkgs.nodejs "npx";
          args = [
            "-y"
            "donsetch"
            "mcp"
            "--supervised"
          ];
        };
        nix = {
          command = pkgs.lib.getExe' pkgs.uv "uvx";
          args = [ "mcp-nixos" ];
        };
      };
    };
  };
}
