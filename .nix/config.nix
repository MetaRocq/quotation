{
  ## DO NOT CHANGE THIS
  format = "1.0.0";
  ## unless you made an automated or manual update
  ## to another supported format.

  ## The attribute to build from the local sources, using the overlay in
  ## `.nix/coq-overlays/metarocq-quotation`, which is shared with MetaRocq
  ## (whose CI builds the main branch of this repository).
  attribute = "metarocq-quotation";

  ## select an entry to build in the following `bundles` set
  default-bundle = "rocq-dev";

  ## The quotation library follows MetaRocq's main branch, which follows the
  ## development version of Rocq.  MetaRocq is built from its main branch,
  ## using the overlay in `.nix/coq-overlays/metarocq`, a copy of the one in
  ## MetaRocq's main branch: update it when that one changes.
  bundles."rocq-dev" = {
    rocqPackages.rocq-core.override.version = "master";
    ## Stdlib master depends on micromega-plugin master
    rocqPackages.micromega-plugin.override.version = "master";
    rocqPackages.stdlib.override.version = "master";
    coqPackages.equations.override.version = "main";
    coqPackages.ExtLib.override.version = "master";
    coqPackages.coq.override.version = "master";
    coqPackages.stdlib.override.version = "master";
    rocqPackages.metarocq.override.version = "main";
    ## Build only the MetaRocq packages the quotation library needs, each in
    ## its own job, not the whole of MetaRocq (its meta-package).
    rocqPackages.metarocq.job = false;
    rocqPackages.metarocq-utils.job = true;
    rocqPackages.metarocq-common.job = true;
    rocqPackages.metarocq-template.job = true;
    rocqPackages.metarocq-pcuic.job = true;
    rocqPackages.metarocq-template-pcuic.job = true;

    push-branches = [ "main" ];
  };

  ## Cachix caches to use in CI
  cachix.coq = {};
  cachix.coq-community = {};
  ## The cache of MetaRocq: pushing to it needs the CACHIX_AUTH_TOKEN secret
  cachix.metacoq.authToken = "CACHIX_AUTH_TOKEN";
}
