{
  stdenv,
  alsa-plugins,
  runtimeShell,
  writeTextFile,
}:
let
  arch = if stdenv.hostPlatform.system == "i686-linux" then "32" else "64";
  name = "ap${arch}";
in
writeTextFile {
  inherit name;
  pname = "alsa-plugins-wrapper";
  version = alsa-plugins.version;
  executable = true;
  destination = "/bin/${name}";
  text = ''
    #!${runtimeShell}
    ALSA_PLUGIN_DIRS=${alsa-plugins}/lib/alsa-lib "$@"
  '';
  checkPhase = ''
    ${stdenv.shellDryRun} "$target"
  '';
}
