# A Proof of the Dittert Conjecture in Dimension 4 via an Exact Constrained Sum-of-Squares Certificate

This repository contains the four-dimensional Lean proof from Section 5 and the five- and six-dimensional extensions described at the end of that section.

[Fixed reproduction snapshot](https://github.com/123ljh0bot/DittertConjecture/tree/paper-revision-2026-12-13-v4)

| Dimension | Main theorems | Certificate identity | Axiom audit |
| --- | --- | --- | --- |
| 4 | [Stability](n4/Main.lean#L6) and [uniqueness](n4/Main.lean#L16) | [Identity.lean](n4/Certificate/Identity.lean) | [Audit.lean](n4/Audit.lean) |
| 5 | [Stability](n5/Main.lean#L6) and [uniqueness](n5/Main.lean#L16) | [Identity.lean](n5/Certificate/Identity.lean) | [Audit.lean](n5/Audit.lean) |
| 6 | [Stability](n6/Main.lean#L6) and [uniqueness](n6/Main.lean#L16) | [Identity.lean](n6/Certificate/Identity.lean) | [Audit.lean](n6/Audit.lean) |

## Check the Lean proofs

Install [Elan](https://github.com/leanprover/elan) to manage the Lean toolchain. Each dimension is a separate Lake project and retains its own `lean-toolchain`, `lakefile.toml` and `lake-manifest.json`. All three specify Lean `v4.30.0-rc1` and pin Mathlib to `0c154d67103f74be3a0f2c509f72ccbf5be9f2a7`.

From the repository root, run the command for the dimension you want to check. `lake exe cache get` retrieves compiled Mathlib dependencies. `lake build` checks the local proof modules. The final command audits the transitive axioms of the certificate identity, the matrix bridge and the two main theorems.

To download only the files needed for the four-dimensional Lean proof, clone the fixed revision with a sparse checkout.

```sh
git clone --depth 1 --filter=blob:none --sparse --branch paper-revision-2026-12-13-v4 https://github.com/123ljh0bot/DittertConjecture.git
cd DittertConjecture
git sparse-checkout set n4
```

```sh
# Dimension 4
( cd n4 && lake exe cache get && lake build && lake env lean Audit.lean )

# Dimension 5
( cd n5 && lake exe cache get && lake build && lake env lean Audit.lean )

# Dimension 6
( cd n6 && lake exe cache get && lake build && lake env lean Audit.lean )
```

These commands use the exact data embedded in the Lean sources. The five- and six-dimensional projects contain large generated polynomial identities and can require substantial memory, time and disk space. The published build and axiom audit logs cover dimension four. [Build log](verification/n4/lake-build.log) · [Build record](verification/n4/lake-build.toml) · [Axiom output](verification/n4/axioms.txt)

## Check or regenerate the rational certificates

The portable rational certificates corresponding to the Lean projects are available as TOML files. The reported certificate construction timings come from separate runs of the pipeline. Raw numerical solver snapshots and serialized Julia caches are not bundled. [N4 certificate](n4/exact_certificate.toml) · [N5 certificate](n5/exact_certificate.toml) · [N6 certificate](n6/exact_certificate.toml)

For the Julia commands, use a regular checkout of the fixed snapshot. If you used the sparse checkout above, run `git sparse-checkout add src scripts spec` and add any other dimension directories you want to use. From the repository root, use Julia `1.12.6` with the supplied `Project.toml` and `Manifest.toml`. Install the pinned Julia dependencies once, then pass any of the three certificate files to the verifier. The verifier checks the supplied certificate in exact arithmetic without running the solver. The Julia package loads the solver interface as a dependency.

```sh
julia --project=. -e 'using Pkg; Pkg.instantiate()'
julia --project=. scripts/verify_exact_data.jl n4/exact_certificate.toml
```

To reproduce the certificate construction described in Section 4.2, use the common Julia entry point and a valid MOSEK license. The pipeline runs the SDP, performs sequential rational recovery and independently verifies the resulting certificate. The manuscript describes the MOSEK Python API. This implementation uses the same optimizer through Julia, JuMP and MosekTools, and constructs the compressed symmetry coordinates before the numerical solve. Numerical searches can yield different exact certificates. [Entry point](run.jl) · [Pipeline](src/Pipeline.jl) · [SDP](src/NumericalSOS.jl) · [Rational recovery](src/ExactRecovery.jl)

The rerun from a public checkout used Julia 1.12.6 and MOSEK 11.2.5. The rerun record gives the recovered parameters, output hashes, and comparison with the earlier timing runs. The published certificate files were checked separately with `verify_exact_data.jl`. [Rerun record](verification/julia-rerun.toml) · [N4 pipeline](verification/n4/julia-reproduction.toml) · [N5 pipeline](verification/n5/julia-reproduction.toml) · [N6 pipeline](verification/n6/julia-reproduction.toml)

The example below constructs and verifies certificates for all three dimensions in separate output directories. Change the dimension list to run a single dimension. Omitting `--certificate-only` also generates Lean sources inside the output directory. The published Lean projects include an additional proof-slicing step for dimension four and separate dependency manifests. Use the fixed snapshot above to obtain that source layout and those manifests.

```sh
(
  set -e
  for n in 4 5 6; do
    output=".reproduction/n$n"
    mkdir -p "$output"
    cp "n$n/instance.toml" "$output/"
    julia --project=. -e 'include("run.jl"); main(ARGS[1], ARGS[2:end])' \
      "$output" --certificate-only
  done
)
```
