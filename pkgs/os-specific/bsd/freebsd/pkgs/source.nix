{
  fetchFromGitHub,
  sourceData,
  freebsd-lib,
}:

# Using fetchFromGitHub from their mirror because we cannot use git during bootstrap
# If you want you could fetchurl from "https://cgit.FreeBSD.org/src" instead.
# The update script still pulls directly from git.freebsd.org
# Note that hashes with `forceFetchGit = true` may be different due to `export-ignore`
# directives in gitattributes files.
let
  source = fetchFromGitHub {
    owner = "freebsd";
    repo = "freebsd-src";
    inherit (sourceData) rev hash;
  };
in
source
// {
  pname = "freebsd-source";
  version = freebsd-lib.version;
}
