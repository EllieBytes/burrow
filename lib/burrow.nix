{ lib, self, ... }:

rec {
  evalBurrow =
    burrow: args:
    lib.evalModules {
      modules = [
        self.modules.burrow
        burrow
      ];

      specialArgs = {
        burrowLib = self;
      }
      // args;
    };
}
