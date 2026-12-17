{ m, ... }: {

    flake.modules.nixos.printing = {
        services.printing.enable = true;

        # find network and Wi-Fi printers
        services.avahi = {
            enable = true;
            nssmdns4 = true;
            openFirewall = true;
        };
        home-manager.sharedModules = [ m.homeManager.printing ];
    };

    flake.modules.homeManager.printing = { pkgs, ... }: {
        home.packages = [ pkgs.system-config-printer ];
    };

}
