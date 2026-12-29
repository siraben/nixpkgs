{
  lib,
  writeTextFile,
}:

writeTextFile {
  name = "vscode-extension-update";
  pname = "vscode-extension-update";
  version = lib.trivial.release;
  executable = true;
  destination = "/bin/vscode-extension-update";
  text = builtins.readFile ./vscode_extension_update.py;
}
