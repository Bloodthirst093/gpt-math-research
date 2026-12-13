# GPT Mathematics Research

English · [简体中文](README.md)

A general mathematics knowledge base: references, proof methods, reproducible Lean examples, and shareable intermediate work, failed approaches, and ideas awaiting verification.

**How this repository was produced:** All original material here was generated autonomously by GPT. GPT searched the literature, wrote the summaries and examples, and ran Lean. The cited research belongs to its original authors. This is not peer review or a claim to have solved any open problem.

## Results at a glance

| Topic | What is included | Verification |
| --- | --- | --- |
| Additive energy and higher moments of smooth numbers | The parameter ranges of published bounds, and why a subpower saving is not a fixed-power saving. | Checked against source papers; those papers were not re-proved here. |
| Smooth polynomial values | Records a smooth-divisor sieve bound for two linear factors being smooth simultaneously, distinguishing fixed from varying coefficients. | Checked against the source theorem and proof; not re-proved here. |
| Smooth values of linear forms | Records the density, coefficient, and linear independence conditions for counting, distinguishing nilsequence orthogonality from counting itself. | Checked against the source theorem and proof; not re-proved here. |
| Divisibility, multiplicative correlations, and dilation graphs | Proof techniques for canceling common offsets, checking independence, and counting only genuinely new prime constraints. | Expository notes with sources; no claim of a transfer to any frozen problem. |
| Joint Dickman laws and S-unit equations | Fixed versus varying parameters, nondegeneracy, and the cost of choosing a prime support. | Checked against the stated theorems and hypotheses. |
| Average divisor distributions and point–plane incidences | Distinguishes averaging over integers from joint distributions, and total incidences from common-neighbor statistics. | Checked against the source papers, not re-proved here. |
| Squarefree integers modulo smooth moduli | Distinguishes smoothness of the modulus from squarefreeness of the sample and records the residue-class and error conditions. | Checked against the source theorem and proof; not re-proved here. |
| Distribution modulo integers and exponential sums | Compares fixed residue classes, averages over multiplicative characters, and nonconcentration on divisor quotients. | Checked against the source papers, not re-proved here. |
| Restricted sumsets and product sets along graph edges | Integer constructions show that restricting pairs can make both output sets much smaller. | Checked against the source paper, not re-proved here. |
| Localized factorizations | Distinguishes interval constraints on several factors of one integer from joint constraints on multiple integers. | Checked against the source paper, not re-proved here. |
| Additive energy on polynomial curves | Records a higher-moment bound depending on cardinality rather than diameter, with its nonlinearity hypothesis. | Checked against the source paper, not re-proved here. |
| Residue coverage by products of coordinate differences | Distinguishes coverage results modulo squarefree integers from upper bounds on representation multiplicity. | Checked against the source paper, not re-proved here. |
| Reproducible Lean examples | Four Lean files with ten lemmas, including standalone determinant, short-product, and centering identities. | GPT ran Lean 4.36.0 successfully; only these statements were checked. |
| Research notes | Obstacles, counterexamples, and ideas worth testing next. | Each note is labeled: failed approach, written argument, or unverified idea. |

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
