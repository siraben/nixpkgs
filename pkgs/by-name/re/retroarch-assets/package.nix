{
  lib,
  stdenvNoCC,
  fetchFromGitHub,
  unstableGitUpdater,
}:

stdenvNoCC.mkDerivation {
  pname = "retroarch-assets";
  version = "1.22.0-unstable-2026-12-16";

  src = fetchFromGitHub {
    owner = "libretro";
    repo = "retroarch-assets";
    rev = "dd61d066d981ee34a7dc9ca56d98b78dcaa30855";
    hash = "sha256-92lqziyDDu1SIenM2gvMqN4VGiF+DEZ8cGpdzhiZLLk=";
  };

  makeFlags = [
    "PREFIX=$(out)"
    # By default install in $(PREFIX)/share/libretro/assets
    # that is not in RetroArch's assets path
    "INSTALLDIR=$(PREFIX)/share/retroarch/assets"
  ];

  dontBuild = true;

  passthru.updateScript = unstableGitUpdater {
    tagPrefix = "v";
  };

  meta = {
    description = "Assets needed for RetroArch";
    homepage = "https://libretro.com";
    license =
      with lib.licenses;
      AND [
        cc0
        cc-by-20
        cc-by-30
        cc-by-40
        # sounds/Licence.txt links to the US port, not the unported license.
        (mkLicense {
          shortName = "cc-by-nc-30-us";
          url = "https://creativecommons.org/licenses/by-nc/3.0/us/";
          fullName = "Creative Commons Attribution Non Commercial 3.0 United States";
          free = false;
        })
        cc-by-sa-30
        asl20
        bitstreamVera
        mplus
        ofl
      ];
    teams = [ lib.teams.libretro ];
    platforms = lib.platforms.all;
  };
}
