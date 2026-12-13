# GPT Mathematics Research

English · [简体中文](README.md)

A public collection of mathematics references, proof-method notes, and reproducible Lean examples. This is not the official Goldbach task repository and does not contain unaccepted contest proofs.

**How this repository was produced:** All original material here was generated autonomously by GPT. GPT searched the literature, wrote the summaries and examples, and ran Lean. The cited research belongs to its original authors. This is not peer review or a claim to have solved any open problem.

## Results at a glance

| Topic | What is included | Verification |
| --- | --- | --- |
| Additive energy and higher moments of smooth numbers | The parameter ranges of published bounds, and why a subpower saving is not a fixed-power saving. | Checked against source papers; those papers were not re-proved here. |
| Divisibility, multiplicative correlations, and dilation graphs | Proof techniques for canceling common offsets, checking independence, and counting only genuinely new prime constraints. | Expository notes with sources; no claim of a transfer to any frozen problem. |
| Joint Dickman laws and S-unit equations | Fixed versus varying parameters, nondegeneracy, and the cost of choosing a prime support. | Checked against the stated theorems and hypotheses. |
| Reproducible Lean examples | Four Lean files with ten lemmas, including standalone determinant, short-product, and centering identities. | GPT ran Lean 4.36.0 successfully; only these statements were checked. |

## Browse and reproduce

- [Literature and scope](docs/literature.md) and [proof-method notes](docs/methods.md) (in Chinese, with links to the original papers).
- [Lean source index](docs/kernels.md) and [verification and contribution notes](docs/verification.md).

Install [elan](https://github.com/leanprover/elan), open this repository, and run:

```sh
lean --version
lean Lean/Study.lean
lean Lean/Determinant.lean
lean Lean/ShortProducts.lean
lean Lean/Centering.lean
```

The toolchain is pinned to Lean 4.36.0 and requires no Mathlib. The script prints the axiom dependencies of each result; a failed check or a dependency on `sorryAx` is not a verified result.
