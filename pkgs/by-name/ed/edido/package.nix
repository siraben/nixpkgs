{
  lib,
  writeShellApplication,
  bc,
  diffutils,
  findutils,
  coreutils,
  firmwarePaths ? [
    "/run/current-system/firmware"
  ],
}:
writeShellApplication {
  name = "edido";
  derivationArgs = {
    pname = "edido";
    version = lib.trivial.release;
  };
  meta = {
    description = "Tool to apply display configuration from `boot.kernelParams`";
    license = lib.licenses.mit;
  };
  runtimeInputs = [
    diffutils
    findutils
    coreutils
    bc
  ];
  text = ''
    FIRMWARE_PATH="''${FIRMWARE_PATH:-"${builtins.concatStringsSep ":" firmwarePaths}"}"
    ${builtins.readFile ./edido.sh}
  '';
}
