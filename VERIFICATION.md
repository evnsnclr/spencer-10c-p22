# Verification status

The bound is proved in Lean 4.33.1 and accepted by Lean's own kernel. No other
kernel has checked it, and no person outside the project has reviewed it.

All runs used x86-64 Linux on Georgia Tech PACE Phoenix, Lean commit
`819816b2e0a3bf405af45ae5c7af2491d8f5bee6` and Mathlib commit
`0df444a360eaa60ab8c11dca51a86af692955474`, on 20 and 21 December 2026 UTC.
The 2,493 hashes in [SHA256SUMS](SHA256SUMS) matched before and after the final
build, the replay of the 901 modules and the comparison.

## What was run

| Check | Job | Result |
| --- | --- | --- |
| Build of the new early potential up to the bound 2.69673 | 17415834 | Passed. 848 modules compiled, the rest restored from earlier builds |
| Build of the final four modules and the literal statement | 17416535 | Passed. All other project modules restored |
| `leanchecker` replay of the 901 modules under `Empirical` | 17418902 | **Replay passed, job recorded as failed**, see below |
| Literal statement, Mathlib-only benchmark, axioms, negative control | 17420718 | Passed |
| Clean build of the 2.697 predecessor from sources | 17415419 | Build passed, 2,450 modules. The job was then cancelled, see below |
| `leanchecker` replay of the other 1,588 modules, in batches of at most 36 | 17420474_6, 17420715_5, 17420715_7, 17421287_3, 17421287_4 | Passed, 47 batches |

The two replays together cover each of the 2,489 modules once. The lists are
[modules-17418902.txt](evidence/modules-17418902.txt) and
[modules-base-replay.txt](evidence/modules-base-replay.txt). The outputs of job
17420718 are [inspect.log](evidence/inspect.log),
[compare.log](evidence/compare.log) and [negative.log](evidence/negative.log).

The theorem, its literal form and the benchmark depend only on `propext`,
`Classical.choice` and `Quot.sound`. The negative control claims 2.696 from the
same theorem and is rejected with a type mismatch. That tests the comparison. It
says nothing about whether 2.696 is true.

## Limits

- **Lean's kernel only.** `leanchecker` replays the compiled proofs in the same
  kernel that built them. NanoDa, con-ron and Comparator have not been run on
  this proof. There is no Palomar registration.
- **No clean build of the whole project.** The 2,489 modules have never been
  built from nothing as one project. The final build restored compiled modules
  from earlier jobs and compiled four. Lake accepted every restored module as up
  to date for its source.
- **1,588 modules were replayed from a separate build.** These are all the modules
  outside `Empirical`. Their sources are byte for byte those of the 2.697
  predecessor, and the replay used the compiled files of its clean build, job
  17415419. The final build and the replay of the 901 modules used compiled files
  from other builds of the same sources. The two sets of compiled files were not
  compared with each other.
- **Job 17418902 is recorded as failed.** It built the final modules, and its
  `leanchecker` process exited with status 0 after replaying all 901 modules. A
  later step, the comparison with the benchmark, then failed. The search path
  listed the source folder before Lake's output, so Lean could not find a
  compiled file. Job 17420718 repeated the build and the comparison with the path
  corrected, on the same inputs, and passed.
- **Job 17415419 is recorded as cancelled.** Its build finished and its compiled
  files were archived. The single-process replay that followed stalled near
  160 GiB, so we stopped it. It counts for nothing here, and the batched replay
  replaced it. Seven of the eight tasks in the first batched attempt, 17420474,
  failed because compiled Mathlib files were missing. Later jobs repeated them,
  and only the repeats that passed are in the table.
- **Trusted inputs.** The runs trust the Lean toolchain and the prebuilt Mathlib
  files for the pinned commits. Mathlib was not rebuilt or replayed.
- **Review.** All mathematical review so far is by AI agents that had seen the
  work. A review on 22 December 2026 found no gap in the statement or the proof
  chain. The proof has not been refereed.
- **The replay script.** The preflight of [scripts/replay.py](scripts/replay.py)
  was tested on this package. The full `run` command has not been executed. Its
  batching follows the script that passed on the predecessor.

The cluster job scripts and full logs are not included, because they carry
account details.
