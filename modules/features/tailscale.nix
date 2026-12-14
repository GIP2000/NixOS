{ m, ... }: {

    flake.modules.nixos.tailscale-client = {

        services.tailscale = {
            extraSetFlags = [ "--operator=gip" ];
            enable = true;
        };

        home-manager.sharedModules = [ m.homeManager.tailscale-client ];

    };
    flake.modules.homeManager.tailscale-client =
        {
            pkgs,
            lib,
            ...
        }:
        {
            programs.noctalia = {
                extraPackages = [
                    pkgs.jq
                    pkgs.xdg-utils
                ];
                settings = {
                    plugins.enabled = [ "davemhammer/tailscale" ];
                    bar.default.end = lib.mkAfter [ "davemhammer/tailscale:status" ];
                };
            };
        };

}
