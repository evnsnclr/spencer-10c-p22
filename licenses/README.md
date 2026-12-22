# Licence review

Reviewed on 22 December 2026 for this package.

| Material | In this package | Licence |
| --- | --- | --- |
| Lean sources, statement checks, script and documents | Yes, original to this project | [Apache 2.0](../LICENSE) |
| Constants and polynomial coefficients from Alex Gu's [pull request 843](https://github.com/teorth/optimizationproblems/pull/843) | Transcribed into Lean files written for this project, listed in [NOTICE](../NOTICE) | Apache 2.0, the licence of the repository it was contributed to. The text is identical to [LICENSE](../LICENSE) |
| Lean 4.33.1, Mathlib and the eight other pinned Lake dependencies | No, downloaded by the build | Their own licences, in their repositories |

Of the 2,489 Lean modules, 166 have the same source as modules of the published
[2.698642 package](https://github.com/evnsnclr/spencer-10c-palomar), which holds
them in a form converted to Lean 4.35.0. The other 2,323 are new here:
1,335 under `Offset`, 850 under `Empirical` and 138 under `Harmonic`. A search of
all module text for copyright lines, licence headers, links and author names
found only the credits to Gu, Iqbal and Reis that NOTICE repeats.

The 2.698642 package also carries two scripts from PalomarTemplate and their
licence. This package uses neither script, so that licence text is not needed.
