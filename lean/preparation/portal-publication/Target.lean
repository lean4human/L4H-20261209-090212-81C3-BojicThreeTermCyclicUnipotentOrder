import Mathlib

open Polynomial

abbrev BojicCyclic.P := Polynomial (ZMod 2)

abbrev BojicCyclic.Mod (f : BojicCyclic.P) := BojicCyclic.P ⧸ Ideal.span {f}

noncomputable def BojicCyclic.project (f : BojicCyclic.P) : BojicCyclic.P →+* BojicCyclic.Mod f :=
  Ideal.Quotient.mk _

noncomputable def BojicCyclic.cyclePolynomial (q : ℕ) : BojicCyclic.P := X ^ q - 1

noncomputable def BojicCyclic.trinomial (a b c : ℕ) : BojicCyclic.P := X ^ a + X ^ b + X ^ c

abbrev BojicCyclic.Local (f : BojicCyclic.P) (m : ℕ) := BojicCyclic.Mod (f ^ (2 ^ m))

noncomputable def BojicCyclic.reduce (f : BojicCyclic.P) (m : ℕ) :
    BojicCyclic.Local f m →+* BojicCyclic.Mod f :=
  Ideal.Quotient.factor
    (Ideal.span_singleton_le_span_singleton.mpr (dvd_pow_self f (by positivity)))

/-- The odd-order unit in the local semisimple–unipotent decomposition. -/
def BojicCyclic.IsSemisimplePart {f : BojicCyclic.P} {m : ℕ}
    (g u : BojicCyclic.Local f m) : Prop :=
  IsUnit u ∧ Odd (orderOf u) ∧
    ∃ ν : BojicCyclic.Local f m, BojicCyclic.reduce f m ν = 0 ∧ IsNilpotent ν ∧
      g = u * (1 + ν)

private noncomputable def twoOddDegree (f : BojicCyclic.P) (s a b c : ℕ) : ℕ := by
  classical
  exact
    let A := min a b
    let D := max a b
    let d := 2 ^ (D - A).factorization 2
    let b₀ := 2 ^ c.factorization 2
    let ζ := AdjoinRoot.root f
    if ζ ^ (D - A) ≠ 1 then s
    else if c = 0 then s * d
    else if d ≠ b₀ then s * min d b₀
    else if ζ ^ A ≠ ζ ^ c then s * d
    else s * (d + 1)

/-- The proposed first positive Taylor degree, with the common dyadic factor restored. -/
noncomputable def BojicCyclic.degree (f : BojicCyclic.P) (a b c : ℕ) : ℕ :=
  let s := 2 ^ (a.gcd (b.gcd c)).factorization 2
  let A := a / s
  let B := b / s
  let C := c / s
  if Odd A ∧ Odd B ∧ Even C then twoOddDegree f s A B C
  else if Odd A ∧ Odd C ∧ Even B then twoOddDegree f s A C B
  else if Odd B ∧ Odd C ∧ Even A then twoOddDegree f s B C A
  else s

open BojicCyclic

/-- Bojić's §11 direction for cyclic rules with three distinct offsets. -/
def wishpool_target_prop : Prop :=
  ∀ (q m a b c : ℕ) (f : BojicCyclic.P),
    Odd q →
    a < 2 ^ m * q → b < 2 ^ m * q → c < 2 ^ m * q →
    a ≠ b → a ≠ c → b ≠ c →
    f.Monic → Irreducible f → f ∣ cyclePolynomial q → ¬ f ∣ trinomial a b c →
    let g := project (f ^ (2 ^ m)) (trinomial a b c)
    let r := BojicCyclic.degree f a b c
    (∃! u : Local f m, IsSemisimplePart (f := f) (m := m) g u) ∧
      ∀ (u : Local f m) (v : BojicCyclic.P),
        IsSemisimplePart (f := f) (m := m) g u →
        g = u * (1 + project (f ^ (2 ^ m)) v) →
        (∀ j : ℕ, j ≤ min r (2 ^ m) ↔ j ≤ 2 ^ m ∧ f ^ j ∣ v) ∧
          IsLeast {p : ℕ | (∃ k : ℕ, p = 2 ^ k) ∧ 2 ^ m ≤ r * p}
            (orderOf (1 + project (f ^ (2 ^ m)) v))
