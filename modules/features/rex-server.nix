{ inputs, ... }: {
    flake.modules.homeManager.rex-server = {
        imports = [
            inputs.rex.homeManagerModules.default
        ];

        programs.rex.enable = true;
        programs.ssh.enable = true;

        services.rex = {
            enable = true;
            extraListen = [
                "tailnet-serve://%t/rex/serve.sock"
            ];
        };
    };
}
