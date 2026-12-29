{
  stdenv,
  writeTextFile,
  jupyter,
  wolfram-for-jupyter-kernel,
}:

let
  wolfram-jupyter = jupyter.override {
    definitions = {
      wolfram = wolfram-for-jupyter-kernel.definition;
    };
  };
in
writeTextFile {
  name = "wolfram-notebook";
  pname = "wolfram-notebook";
  version = wolfram-jupyter.version;
  executable = true;
  destination = "/bin/wolfram-notebook";
  text = ''
    #! ${stdenv.shell}
    ${wolfram-jupyter}/bin/jupyter-notebook
  '';
}
