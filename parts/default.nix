{ burrowLib }:

top@{
  config,
  inputs,
  lib,
  ...
}:

let
  burrow = burrowLib.burrow {
    inherit (config) burrow;
    outputs = config.flake;
    specialArgs = {
      inherit inputs;
    };
  };
in
{
  imports = [
    ./options.nix
    ./build.nix
  ];

  _module.args.burrow = {
    lib = burrowLib;
    build =
      {
        outputs ? config.flake,
        inputs ? top.inputs,
        burrow ? config.burrow,
      }:
      burrowLib.build.callBuilders outputs burrow {
        inherit inputs;
      };
  };

  burrow.nixpkgs.nixpkgs = lib.mkDefault (
    inputs.nixpkgs or (throw ''
      burrow/flake-parts:
        No `nixpkgs` input found. Please add `nixpkgs` to your inputs or specify burrow.nixpkgs.nixpkgs.
    '')
  );

  flake.burrow = lib.mkForce (burrowLib.build.present config.flake config.burrow { inherit inputs; });

  burrow.systems = lib.mkDefault config.systems;
}
