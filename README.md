# The Dittert Conjecture in Dimension 4

This repository accompanies *The Dittert Conjecture in Dimension 4*. It contains the four-dimensional Lean proof from Section 5 and the five- and six-dimensional extensions described at the end of that section.

| Dimension | Main theorems | Certificate identity | Axiom audit |
| --- | --- | --- | --- |
| 4 | [Stability](n4/Main.lean#L6) and [uniqueness](n4/Main.lean#L16) | [Identity.lean](n4/Certificate/Identity.lean) | [Audit.lean](n4/Audit.lean) |
| 5 | [Stability](n5/Main.lean#L6) and [uniqueness](n5/Main.lean#L16) | [Identity.lean](n5/Certificate/Identity.lean) | [Audit.lean](n5/Audit.lean) |
| 6 | [Stability](n6/Main.lean#L6) and [uniqueness](n6/Main.lean#L16) | [Identity.lean](n6/Certificate/Identity.lean) | [Audit.lean](n6/Audit.lean) |

## Check the Lean proofs

Install [Elan](https://github.com/leanprover/elan) to manage the Lean toolchain. Each dimension is a separate Lake project and retains its own `lean-toolchain`, `lakefile.toml` and `lake-manifest.json`. All three specify Lean `v4.30.0-rc1` and pin Mathlib to `0c154d67103f74be3a0f2c509f72ccbf5be9f2a7`.

From the repository root, run the command for the dimension you want to check. `lake exe cache get` retrieves compiled Mathlib dependencies. `lake build` checks the local proof modules. The final command audits the transitive axioms of the certificate identity, the matrix bridge and the two main theorems.

```sh
# Dimension 4
( cd n4 && lake exe cache get && lake build && lake env lean Audit.lean )

# Dimension 5
( cd n5 && lake exe cache get && lake build && lake env lean Audit.lean )

# Dimension 6
( cd n6 && lake exe cache get && lake build && lake env lean Audit.lean )
```

These commands use the exact data embedded in the Lean sources and require neither Julia nor an SDP solver. The five- and six-dimensional projects contain large generated polynomial identities and can require substantial memory, time and disk space. The four-dimensional project completed a clean build of the local proof modules using cached Mathlib dependencies. The records include the build log and separate axiom output. [Build log](verification/n4/lake-build.log) · [Build record](verification/n4/lake-build.toml) · [Axiom output](verification/n4/axioms.txt)

## Check or regenerate the rational certificates

The portable rational certificates for independent algebraic verification are available as TOML files. Raw numerical solver snapshots and serialized Julia caches are not bundled. [N4 certificate](n4/exact_certificate.toml) · [N5 certificate](n5/exact_certificate.toml) · [N6 certificate](n6/exact_certificate.toml)

From the repository root, use Julia `1.12.6` with the supplied `Project.toml` and `Manifest.toml`. Install the pinned Julia dependencies once, then pass any of the three certificate files to the verifier. The verifier checks the supplied certificate in exact arithmetic without running the solver. The Julia package loads the solver interface as a dependency.

```sh
julia --project=. -e 'using Pkg; Pkg.instantiate()'
julia --project=. scripts/verify_exact_data.jl n4/exact_certificate.toml
```

To reproduce the certificate construction described in Section 4.2, use the common Julia entry point and a valid MOSEK license. The pipeline runs the SDP, performs sequential rational recovery and independently verifies the resulting certificate. The manuscript describes the MOSEK Python API. This implementation uses the same optimizer through Julia, JuMP and MosekTools, and constructs the compressed symmetry coordinates before the numerical solve. Numerical searches can yield different exact certificates. [Entry point](run.jl) · [Pipeline](src/Pipeline.jl) · [SDP](src/NumericalSOS.jl) · [Rational recovery](src/ExactRecovery.jl)

The example below runs the four-dimensional construction in a separate output directory. For dimensions five and six, use the corresponding `instance.toml` and change the output directory. Omitting `--certificate-only` also generates Lean sources inside the output directory. The published proof projects are the pinned trees listed below.

```sh
mkdir -p .reproduction/n4
cp n4/instance.toml .reproduction/n4/
julia --project=. -e 'include("run.jl"); main(ARGS[1], ARGS[2:end])' \
  .reproduction/n4 --certificate-only
```

## Source versions

The three Lean projects were imported from the following public commits. The Lean source files and Lake project configurations are unchanged from those commits. This repository adds the shared Julia reproduction code, portable certificates, and verification instructions.

| Directory | Original Lean project commit |
| --- | --- |
| `n4/` | [a8e7a885559560ab452447436df1e90bf4c313e3](https://github.com/123ljh0bot/DittertConjecture--4/tree/a8e7a885559560ab452447436df1e90bf4c313e3) |
| `n5/` | [51f335c26f87c58540c784fc461e9d27315f1b3d](https://github.com/123ljh0bot/DittertConjecture--5/tree/51f335c26f87c58540c784fc461e9d27315f1b3d) |
| `n6/` | [a54830b172501eca0bb844a7b2ab29809675853a](https://github.com/123ljh0bot/DittertConjecture--6/tree/a54830b172501eca0bb844a7b2ab29809675853a) |

Use the tag `paper-revision-2026-12-13` to retrieve this fixed snapshot.
