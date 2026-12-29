{
  replaceVarsWith,
  runtimeShell,
  lib,
}:

replaceVarsWith {
  name = "xargs-j";
  pname = "xargs-j";
  version = lib.trivial.release;
  src = ./xargs-j.sh;
  dir = "bin";
  isExecutable = true;

  replacements = {
    inherit runtimeShell;
  };
}
