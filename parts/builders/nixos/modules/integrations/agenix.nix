{
  inputs,
  config,
  lib,
  ...
}:

let
  inherit (lib) mkEnableOption mkOption types;
  inherit (types) nullOr;
in
{
  options.agenix = {
    enable = mkEnableOption "agenix integration for this host";

    agenix = mkOption {
      type = types.raw;
      defaultText = "inputs.agenix";
      default =
        inputs.agenix or (throw ''
          burrow/nixos:
            Host `${config.name}` enables agenix integration, but no agenix input was specified.
            Please add `agenix` to your inputs or specify at `agenix.agenix`
        '');

      description = ''
        Your agenix input, throws if none is found *and* agenix is enabled.
      '';
    };

    agenixModule = mkOption {
      type = types.deferredModule;
      defaultText = "agenix.nixosModules.default";
      default = config.agenix.agenix.nixosModules.default;
      description = ''
        module to inject adding agenix integration to the host.
      '';
    };

    secretsPath = mkOption {
      type = nullOr types.path;
      defaultText = "null";
      default = null;
      description = ''
        Path to global secrets directory.
        If specified, will be injected as `secretsPath` in specialArgs.
      '';
    };
  };
}
