{ ... }: {
    flake.modules.nixos.oom = {
        zramSwap.enable = true;

        services.earlyoom = {
            enable = true;
            enableNotifications = true;
            freeMemThreshold = 5;
            freeSwapThreshold = 10;
        };

        # keep sync (16) and add process signalling (64) for Alt+SysRq+F
        boot.kernel.sysctl."kernel.sysrq" = 80;

    };

}
