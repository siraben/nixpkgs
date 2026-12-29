{
  lib,
  perl,
  writeTextFile,
}:

writeTextFile {
  name = "jre-generate-cacerts";
  pname = "jre-generate-cacerts";
  version = lib.trivial.release;
  executable = true;
  text = ''
    #! ${lib.getExe (perl.withPackages (_: [ ]))}
  ''
  + builtins.readFile ./generate-cacerts.pl;
}
