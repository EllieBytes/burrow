{ lib, self, ... }:

rec {
  evalBurrow =
    burrow: args:
    lib.evalModules {
      modules = [
        ./modules/burrow.nix
        burrow
      ];

      extraSpecialArgs = {
        burrowLib = self;
      }
      // args;
    };

  burrow =
    args@{
      burrow ? { },
      outputs ? null,
      specialArgs ? { },
      ...
    }:
    let
      burrow = (evalBurrow args.burrow args).config;
      outputs =
        if args ? outputs && args.outputs == null then
          lib.fix (out: self.build.callBuilders out burrow specialArgs)
        else
          self.build.callBuilders args.outputs burrow specialArgs;
    in
    rec {
      inherit outputs;
      presented = self.build.present outputs;
    };
}
