# The Pythagorean theorem in Lean 4

This entry proves the Pythagorean theorem for two perpendicular vectors and explains the proof for a reader who knows high school geometry but has never used Lean.

## Versions and check command

- Lean: 4.15.0
- Mathlib: v4.15.0

From this directory, run:

```bash
lake exe cache get
lake build
```

The proof is in `Pythagorean.lean`. It contains no `sorry` and adds no new axioms. The final `#print axioms pythagorean` line asks Lean to list the standard axioms used by the finished proof.

## The statement

The theorem is:

```lean
theorem pythagorean {E : Type*} [NormedAddCommGroup E]
    [InnerProductSpace ℝ E] (u v : E)
    (h : ⟪u, v⟫_ℝ = 0) :
    ‖u + v‖ ^ 2 = ‖u‖ ^ 2 + ‖v‖ ^ 2
```

Read `u` and `v` as the two legs of a right triangle, drawn as arrows from the same corner. The expression `‖u‖` means the length of `u`. The expression `⟪u, v⟫_ℝ` is the real inner product, also called the dot product in ordinary coordinates. For nonzero arrows, a dot product of zero is the algebraic way to say that the arrows are perpendicular. The arrow `u + v` closes the triangle, so it plays the role of the hypotenuse.

A coordinate example is `u = (3, 0)` and `v = (0, 4)`. Their dot product is `3 * 0 + 0 * 4 = 0`. Their sum is `(3, 4)`, and the theorem gives `5 ^ 2 = 3 ^ 2 + 4 ^ 2`. The Lean proof is more general than this example because it works in any real inner product space, not only in the two dimensional coordinate plane.

## Walkthrough of the proof

The first step records that perpendicularity is symmetric:

```lean
have hsymm : ⟪v, u⟫_ℝ = 0 := by
  rw [real_inner_comm]
  exact h
```

The hypothesis `h` says `⟪u, v⟫_ℝ = 0`. The lemma `real_inner_comm` says that swapping the two sides of a real inner product does not change its value. Rewriting with that lemma turns the goal into the original hypothesis, and `exact h` closes it.

The main calculation then has three lines. First, squared length is rewritten as a vector dotted with itself:

```lean
‖u + v‖ ^ 2 = ⟪u + v, u + v⟫_ℝ
```

This is the bridge from geometry to algebra. Lengths are what the theorem is about, but inner products are easier to expand.

Second, the inner product is expanded into four terms:

```lean
⟪u, u⟫_ℝ + ⟪u, v⟫_ℝ + ⟪v, u⟫_ℝ + ⟪v, v⟫_ℝ
```

This is the same pattern as expanding `(a + b) * (a + b)` in school algebra. The two middle terms are the cross terms. They measure how much the two legs point in the same direction. Perpendicular legs have no shared direction, so both cross terms are zero.

Third, the proof substitutes `h` and `hsymm`, turns `⟪u, u⟫_ℝ` back into `‖u‖ ^ 2`, turns `⟪v, v⟫_ℝ` back into `‖v‖ ^ 2`, and finishes the remaining arithmetic with `ring`. The result is exactly the Pythagorean identity.

## How Lean works, for a beginner

Lean is a proof assistant. That means it is software for writing mathematical statements and proofs in a formal language, then checking every step mechanically. A human still chooses the ideas and the route. Lean checks that the route really reaches the stated destination.

A type is a category of objects. For example, `ℝ` is the type of real numbers, and `E` in this proof is a type of vectors. A proposition is a statement that can be true or false, such as `⟪u, v⟫_ℝ = 0`. In Lean, a proof of a proposition is itself a term with that proposition as its type. This is why a theorem statement and its proof fit together so tightly.

Tactics are commands used to build a proof step by step. In this file, `rw` rewrites a goal using a known equality, `exact` supplies a term that matches the goal, `simp` applies a set of simplification lemmas, and `ring` proves identities that follow from the rules of commutative ring arithmetic. Tactics are helpful, but they are not trusted merely because they ran. They produce a proof term, and Lean's kernel checks that proof term against the theorem statement. The kernel is the small trusted core that decides whether the proof is valid.

Mathlib is the large community library of formalized mathematics for Lean. It contains definitions and lemmas about algebra, analysis, geometry, number theory, and many other subjects. This entry uses Mathlib for the notions of norm, real inner product space, and lemmas such as `real_inner_comm` and `real_inner_self_eq_norm_sq`. Using a library lemma is similar to citing a standard theorem in a written proof, except that Lean can inspect the cited proof all the way down.

## Where Lean is used beyond this example

Lean is used to formalize research level mathematics, so that long proofs can be checked by a kernel rather than only read by people. It is also used in software and hardware verification, where a formal proof can rule out classes of bugs in programs, compilers, protocols, and circuits. Cryptography uses formal methods to check that constructions and implementations match their specifications. AI theorem proving systems use Lean as an environment where a proposed proof either checks or does not, which gives a clear success signal. In teaching, Lean can make hidden assumptions visible because every definition and step has to be stated precisely enough for the kernel to check.
