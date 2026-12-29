{ fetchFromGitHub }:
# To cache schema as a package so network calls are not
# necessary at runtime, allowing use in package builds you can use the following:

#   KUBEVAL_SCHEMA_LOCATION="file:///${kubeval-schema}";
let
  rev = "6a498a60dc68c5f6a1cc248f94b5cd1e7241d699";
  package = fetchFromGitHub {
    name = "kubeval-schema";
    owner = "instrumenta";
    repo = "kubernetes-json-schema";
    inherit rev;
    sha256 = "1y9m2ma3n4h7sf2lg788vjw6pkfyi0fa7gzc870faqv326n6x2jr";
  };
in
package
// {
  pname = "kubeval-schema";
  version = rev;
}
// {
  # the schema is huge (> 7GB), we don't get any benefit from building int on hydra
  meta.hydraPlatforms = [ ];
}
