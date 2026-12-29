{
  runCommand,
  lib,
  version,
}:

runCommand "openbsd-compat"
  {
    pname = "openbsd-compat";
    inherit version;
    include = ./include;

    meta = {
      description = "Header-only library for running OpenBSD software on Linux";
      platforms = lib.platforms.linux;
      maintainers = with lib.maintainers; [ artemist ];
    };
  }
  ''
    mkdir -p $out
    cp -R $include $out/include
  ''
