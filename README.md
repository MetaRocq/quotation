# MetaRocq Quotation

Gallina quotation functions for [MetaRocq](https://github.com/MetaRocq/metarocq):
the `MetaRocq.Quotation` library, opam package `rocq-metarocq-quotation`.

It provides functions `□T → □□T` for `□T := Ast.term` (currently implemented)
and for `□T := { t : Ast.term & Σ ;;; [] |- t : T }` (still in the works):
`Ast.term → Ast.term` and `(Σ ;;; [] |- t : T) → Ast.term` functions for
Template and PCUIC terms, in `MetaRocq.Quotation.ToTemplate.All` and
`MetaRocq.Quotation.ToPCUIC.All`. Ultimately the goal is to prove that `□` is
a lax monoidal semicomonad, which is sufficient for proving Löb's theorem.

See [theories/README.md](theories/README.md) for the public-facing interface
and an overview of the development.

This library used to be part of the MetaRocq repository: its history was
kept when it was split from it.

## Building

The library depends on the MetaRocq packages `rocq-metarocq-template`,
`rocq-metarocq-pcuic` and `rocq-metarocq-template-pcuic`, of the same version.
For the development version, pin MetaRocq's `main` branch:

    opam pin add -n -y git+https://github.com/MetaRocq/metarocq.git#main
    opam install . --deps-only
    dune build

or install it with `opam install .`.

To develop against a MetaRocq source tree instead, put both checkouts in one
dune workspace: a directory containing `metarocq/`, `quotation/` and a
`dune-workspace` file with the line `(lang dune 3.22)`. Running
`dune build quotation` there builds the quotation library and the parts of
MetaRocq it needs.

### With Nix

The CI builds the library with Nix (see `.nix/config.nix`), against
MetaRocq's `main` branch and the development versions of Rocq, its standard
library, Equations and ExtLib, using the `metacoq` Cachix cache:

    nix-build --argstr job metarocq-quotation

MetaRocq is built with the overlay in `.nix/coq-overlays/metarocq`, a copy
of the one in MetaRocq's `main` branch, and the library with the overlay in
`.nix/coq-overlays/metarocq-quotation`, which MetaRocq's own Nix CI also
uses to build the `main` branch of this repository: keep both in sync with
MetaRocq. After changing `.nix/config.nix`, regenerate the workflow, and
then update the versions of the actions it uses, as dependabot does:

    nix-build -o action.json -E '(import ./default.nix { inNixShell = true;
      do-nothing = true; bundle = "rocq-dev"; }).jsonActionFile'
    nix-shell -p remarshal --run "json2yaml -i action.json \
      -o .github/workflows/nix-action-rocq-dev.yml"

## License

MIT, see [LICENSE](LICENSE). See the
[MetaRocq README](https://github.com/MetaRocq/metarocq#team--credits) for the
team and credits.
