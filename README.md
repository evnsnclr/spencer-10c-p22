# An upper bound of 2.69668845 for the Spencer discrepancy constant

For every order $n$ and every real $n\times n$ matrix $A$ with entries in
$[-1,1]$ there is a sign vector $x\in\{-1,1\}^n$ with

$$\|Ax\|_\infty \le \frac{269668845}{100000000}\sqrt n .$$

So constant [10c](https://teorth.github.io/optimizationproblems/constants/10c.html)
of the optimization constants collection is at most $2.69668845$. One sign vector
serves all rows, the bound holds for every $n$, and there is no additive error.
Nothing here concerns the lower bound or the exact value.

This is a Lean 4.33.1 proof checked by Lean's own kernel. It has not been
refereed, registered or checked by a second kernel, and all 2,489 modules have
not yet been built from nothing as one project.
[VERIFICATION.md](VERIFICATION.md) says exactly what was run and what was not.

## The statement in Lean

The final theorem is in
[P22Final.lean](lean/Spencer/Empirical/P22Final.lean):

```lean
theorem Spencer.Empirical.A269673.P22.upper :
    Problem10c.C ≤ 269668845/100000000
```

Here `Problem10c.C` is the infimum of the admissible constants, and
[Constant.lean](lean/Spencer/Constant.lean) proves that it is itself admissible.
[Inspect.lean](Inspect.lean) derives the literal form, which uses only Mathlib
notions:

```lean
theorem all_real (n : ℕ) (A : Matrix (Fin n) (Fin n) ℝ) (ha : ∀ i j, |A i j| ≤ 1) :
    ∃ ε : Fin n → ℝ, (∀ j, ε j = 1 ∨ ε j = -1) ∧
      ∀ i, |∑ j, A i j * ε j| ≤ (269668845/100000000)*Real.sqrt n
```

Both depend only on `propext`, `Classical.choice` and `Quot.sound`.
[checks/Benchmark.lean](checks/Benchmark.lean) states the same target a second
time without importing this project, and [checks/Compare.lean](checks/Compare.lean)
proves it from the final theorem.

## The argument

The structure is that of the
[2.698642 proof](https://github.com/evnsnclr/spencer-10c-palomar). A fractional
point descends along a moving potential while the mean row potential stays
negative, a terminal estimate takes over at a switch, and a weighting of the
cube vertices rounds the stopping point. These parts are new:

- a new early potential, checked on 120 rank strips and 331 price rectangles;
- a terminal estimate that uses an empirical average over the rows, with its
  price inequality checked in 1,293 modules;
- a rounding estimate with a Fourier factor, checked on 35 panels and a tail;
- the switch between the first two, at $T = 5.474994588$ and
  $\beta = 0.0000120008$, checked on 20 Bernstein intervals.

Each numerical step is exact integer or rational arithmetic decided in Lean's
kernel. There is no `sorry`, no `native_decide` and no added axiom.

## Check the files

```bash
shasum -a 256 -c PACKAGE.sha256
python3 -IB scripts/replay.py preflight /path/to/new-directory
```

`PACKAGE.sha256` covers every file here. `SHA256SUMS` covers the Lean sources
and build files alone and is the list used in the runs in VERIFICATION.md.
The preflight takes seconds and runs no Lean.

## Build

Use Linux with git and [elan](https://github.com/leanprover/elan). The toolchain
and all dependencies are pinned.

```bash
cd lean
lake exe cache get
lake build Spencer.Empirical.P22Final
lake env lean ../Inspect.lean
```

Name the target as shown. Plain `lake build` fails, because the default target
expects a root module that this package does not have.

To build, replay every module in Lean's kernel and run the statement checks:

```bash
LEAN_NUM_THREADS=8 python3 -IB scripts/replay.py run /path/to/new-directory
```

The replay runs `leanchecker` on 36 modules at a time, because a single process
over a project of this size stalled near 160 GiB. `--batch` changes the size.
The full `run` command has not been executed end to end.

## Measured cost

All figures are from x86-64 Linux. Memory is the peak the scheduler reported for
the whole job.

| Step | Modules | Threads | Wall time | CPU time | Peak memory |
| --- | --- | --- | --- | --- | --- |
| Build of the new early potential and its assembly | 848 | 10 | 1 h 42 min | 16.6 h | 131 GiB |
| Build of the switch and the final theorem | 4 | 8 | 75 s | 3 min | 19 GiB |
| Clean build of the 2.697 predecessor, which has 1,639 of these modules | 2,450 | 12 | 2 h 36 min | 30.4 h | Not measured alone, limit 160 GiB |
| Replay of all modules under `Empirical`, one process | 901 | 12 | 1 h 29 min | 17.6 h | 69 GiB |
| Replay of the other modules, in 47 batches over 5 jobs | 1,588 | 8 | 44 to 50 min each | 16.8 h | 37 to 114 GiB |

We expect a full build to cost about as much as the predecessor's, but nobody has
measured it. Plan for 192 GiB of memory. Fewer threads should need less.

## Credit

Evan Sinclair Smith directed the research. OpenAI Codex agents developed,
formalized and reviewed the proof. Anthropic Claude reviewed it and prepared
this package. All review so far is by AI agents.

The proof builds on the variational strategy of
[Reis and Song](https://arxiv.org/abs/2609.34471), the coordinate function,
descent and weighted rounding of
[Alex Gu](https://github.com/teorth/optimizationproblems/pull/843), the scaling of
[Rahim Iqbal](https://github.com/abdulrahimiqbal/verified-world-records/tree/00d4e4acac99c86358b61959a5b7b0019b10a453/examples/spencer_c10c)
and the coupled rows of
[Ali Uyar](https://github.com/aliuyar1234/verified-math-bounds/blob/85971c2db244a4109f904b40114bf547c58917c4/132-spencer-discrepancy/R2_PROOF.md).
Devin Wright (NIGHTFALL) and Nakul Tiruviluamala retuned the switch in earlier
proofs before this one. [NOTICE](NOTICE) gives the details.

## Licence

Copyright 2026 Evan Sinclair Smith. Original contributions are under
[Apache 2.0](LICENSE). See [NOTICE](NOTICE) and the
[licence review](licenses/README.md).
