{ ... }: {
    sops = {
        defaultSopsFile = ./secrets.yaml;
        secrets.example = {};
    };
}
