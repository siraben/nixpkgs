{
  lib,
  mkCoqDerivation,
  smpl,
  equations,
  metacoq,
  python3,
  time,
  coq,
  version ? null,
}:

let
  # Upstream pins Equations 1.2.3 and MetaCoq beta1 for Coq 8.12; later
  # releases are not source-compatible with this development.
  equations_1_2_3 = (equations.override { version = "1.2.3+coq8.12"; }).overrideAttrs {
    # Coq 8.12 predates the `rocq makefile` subcommand.
    preBuild = "coq_makefile -f _CoqProject -o Makefile.coq";
  };
  metacoq_1_0_beta1 =
    (metacoq.override {
      single = true;
      version = "1.0-beta1-8.12";
      equations = equations_1_2_3;
    }).overrideAttrs
      (old: {
        nativeBuildInputs = (old.nativeBuildInputs or [ ]) ++ [
          python3
          time
        ];
        patchPhase = (old.patchPhase or "") + ''
          patchShebangs ./checker/update_plugin.sh
        '';
        # Coq 8.12's installed timing helper has an unpatched /usr/bin/env
        # shebang, so invoke it explicitly in MetaCoq's timed examples.
        COQMAKE_ONE_TIME_FILE = "${python3}/bin/python3 ${coq}/lib/coq/tools/make-one-time-file.py";
      });
in

mkCoqDerivation {
  pname = "time-invariance-thesis-for-L";
  owner = "uds-psl";

  release."0-unstable-2023-07-05" = {
    rev = "14485a957e7202c6eeee9c71ec7b83e4fa75d8fd";
    hash = "sha256-xK7XxHBNmIshLQK9r/inBHHqQqUKgEVYwTXAPyQom7U=";
  };

  inherit version;
  defaultVersion = lib.switch coq.coq-version [
    {
      case = "8.12";
      out = "0-unstable-2023-07-05";
    }
  ] null;

  propagatedBuildInputs = [
    smpl
    equations_1_2_3
    metacoq_1_0_beta1
  ];

  meta = {
    description = "A Mechanised Proof of the Time Invariance Thesis for the Weak Call-by-value λ-Calculus";
    maintainers = with lib.maintainers; [ siraben ];
    license = lib.licenses.cecill21;
    platforms = lib.platforms.unix;
  };
}
