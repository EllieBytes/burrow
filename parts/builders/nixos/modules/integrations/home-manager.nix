{ lib, inputs, ... }:

let
  inherit (lib) mkOption mkEnableOption types;
  inherit (types)
    nullOr
    listOf
    attrsOf
    lazyAttrsOf
    ;
in
{
  options.home-manager = {
    enable = mkEnableOption "home-manager on this host";

    home-manager = mkOption {
      type = nullOr types.raw;
      defaultText = "inputs.home-manager";
      default = inputs.home-manager or null;
      example = lib.literalExpression "inputs.home-manager";
      description = ''
        Home-manager input to use.
      '';
    };

    useGlobalPkgs = mkOption {
      type = types.bool;
      default = true;
      example = false;
      description = ''
        Whether or not to use tho global instance of nixpkgs (pkgs) for home-manager.
      '';
    };

    useUserPackages = mkOption {
      type = types.bool;
      default = true;
      example = false;
      description = ''
        Whether or not to use user packages.
      '';
    };

    extraSpecialArgs = mkOption {
      type = lazyAttrsOf types.unspecified;
      defaultText = "{ }";
      default = { };
      description = ''
        Extra arguments to pass to the home-manager configuration.
      '';
    };

    modules = mkOption {
      type = listOf types.deferredModule;
      defaultText = "[ ]";
      default = [ ];
      description = ''
        Modules to pass to the configuration.

        NOTE:
          homeModules.default will be passed from the flake if present
      '';
    };

    users = mkOption {
      type = attrsOf types.deferredModule;
      defaultText = "{ }";
      default = { };
      description = ''
        An attribute set mapping names to home-manager modules.
      '';
    };
  };
}
