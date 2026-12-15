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
                    widget.tailscale = {
                        type = "davemhammer/tailscale:status";
                        show_counts = false;
                    };
                    plugin_settings."davemhammer/tailscale" = {
                        notify_on_peer_change = false;
                    };
                };
            };
        };

}
