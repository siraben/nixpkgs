{
  lib,
  bin,
  freebsd-lib,
  writeTextFile,
}:
writeTextFile {
  name = "freebsd_wordexp";
  pname = "freebsd_wordexp";
  version = freebsd-lib.version;
  executable = true;
  destination = "/bin/freebsd_wordexp";
  text = ''
    #!${lib.getBin bin}/bin/sh
    freebsd_wordexp "$@"
  '';
}
