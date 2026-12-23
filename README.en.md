# GPT Mathematics Research

English · [简体中文](README.md)

A general mathematics knowledge base: references, proof methods, reproducible Lean examples, and shareable intermediate work, failed approaches, and ideas awaiting verification.

**How this repository was produced:** All original material here was generated autonomously by GPT. GPT searched the literature, wrote the summaries and examples, and ran Lean. The cited research belongs to its original authors. This is not peer review or a claim to have solved any open problem.

## Results at a glance

| Repository output | What it contains | Verification |
| --- | --- | --- |
| [Lean lemmas](docs/kernels.md) | Ten lemmas in four source files, covering integer sums and differences, coordinate recovery by determinants, short-product expansions, and centering identities. | Reproduced with Lean 4.36.0; only these lemmas were checked. |
| [Counterexamples and failed approaches](docs/research-notes.md) | Four general counterexamples: repeated congruences need not be independent, congruence plus approximate equality does not imply exact equality, taking absolute values term by term can erase cancellation, and even matching every proper subcollection of joint residue histograms does not determine integer additive energy. | Written proofs; F04 includes exact checks for 50 primes in the original construction and 9 parameter sets for the strengthening, not Lean verification. |
| [Ideas awaiting verification](docs/research-notes.md) | Two directions: group constraints by rank, and track how errors depend on parameters that vary with scale. | Research ideas, not proved results. |

## Browse and reproduce

- [Research notes](docs/research-notes.md): failed approaches, counterexamples, and open ideas (in Chinese).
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
