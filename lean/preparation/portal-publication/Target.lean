import Mathlib

def DeFrancoSieveTarget.Admissible (ks : List ℕ) : Prop :=
  2 ≤ ks.length ∧ ∀ k ∈ ks, 1 < k

def DeFrancoSieveTarget.PositiveMultiple (seeds : Finset ℕ) (x : ℤ) : Prop :=
  ∃ k ∈ seeds, ∃ c : ℤ, 1 ≤ c ∧ x = c * (k : ℤ)

def DeFrancoSieveTarget.sift (A divisors : Finset ℕ) : Finset ℕ :=
  A.filter fun x => ∀ k ∈ divisors, ¬ k ∣ x

structure DeFrancoSieveTarget.Stage where
  modulus : ℕ
  A : Finset ℕ
  B : Finset ℕ

def DeFrancoSieveTarget.initial (ks : List ℕ) : DeFrancoSieveTarget.Stage :=
  let a := Finset.Icc 1 ks.prod \ ks.toFinset
  ⟨ks.prod, a, DeFrancoSieveTarget.sift a ks.toFinset⟩

def DeFrancoSieveTarget.Stage.next (s : DeFrancoSieveTarget.Stage) :
    DeFrancoSieveTarget.Stage :=
  let modulus := s.modulus * s.B.prod id
  let a := Finset.image₂ (fun b r => b + r * s.modulus) s.B
    (Finset.range (modulus / s.modulus))
  ⟨modulus, a, DeFrancoSieveTarget.sift a (s.B.erase 1)⟩

/-- Internal index zero stores the first positive stage. -/
def DeFrancoSieveTarget.stage (ks : List ℕ) : ℕ → DeFrancoSieveTarget.Stage
  | 0 => DeFrancoSieveTarget.initial ks
  | j + 1 => (DeFrancoSieveTarget.stage ks j).next

def DeFrancoSieveTarget.M (ks : List ℕ) : ℕ → ℕ
  | 0 => 1
  | j + 1 => (DeFrancoSieveTarget.stage ks j).modulus

def DeFrancoSieveTarget.A (ks : List ℕ) : ℕ → Finset ℕ
  | 0 => ∅
  | j + 1 => (DeFrancoSieveTarget.stage ks j).A

def DeFrancoSieveTarget.B (ks : List ℕ) : ℕ → Finset ℕ
  | 0 => ∅
  | j + 1 => (DeFrancoSieveTarget.stage ks j).B

/-- Both exclusions and the offset difference are taken in the integers. -/
def DeFrancoSieveTarget.Witness (ks : List ℕ) (p q : ℕ) (r t₁ t₂ : ℤ) : Prop :=
  0 < r ∧ 0 < t₁ ∧ 0 < t₂ ∧
  (p : ℤ) = r * (DeFrancoSieveTarget.M ks 1 : ℤ) - t₁ ∧
  (q : ℤ) = r * (DeFrancoSieveTarget.M ks 1 : ℤ) + t₂ ∧
  t₂ - t₁ < (DeFrancoSieveTarget.M ks 1 : ℤ) ∧
  ¬ DeFrancoSieveTarget.PositiveMultiple ks.toFinset t₂ ∧
  ¬ DeFrancoSieveTarget.PositiveMultiple ks.toFinset ((DeFrancoSieveTarget.M ks 1 : ℤ) - t₁)

def DeFrancoSieveTarget.TwinPrimeAnalogue (ks : List ℕ) (i p q : ℕ) : Prop :=
  p.Prime ∧ q.Prime ∧
  p ∈ DeFrancoSieveTarget.A ks i ∪ DeFrancoSieveTarget.A ks (i + 1) ∧
  q ∈ DeFrancoSieveTarget.A ks (i + 1) ∧
  ∃ r t₁ t₂ : ℤ, DeFrancoSieveTarget.Witness ks p q r t₁ t₂

/-- The interval convention in §5.2 tests the second coordinate. -/
def DeFrancoSieveTarget.InInterval (ks : List ℕ) (i q : ℕ) : Prop :=
  q ∈ Finset.Icc (DeFrancoSieveTarget.M ks i) (DeFrancoSieveTarget.M ks (i + 1))

def wishpool_target_prop : Prop :=
  ∀ (ks : List ℕ) (i : ℕ), DeFrancoSieveTarget.Admissible ks → 1 ≤ i →
    (∃ p q : ℕ, DeFrancoSieveTarget.TwinPrimeAnalogue ks i p q ∧
      DeFrancoSieveTarget.InInterval ks i q) ∧
    (∃ p q : ℕ, DeFrancoSieveTarget.TwinPrimeAnalogue ks i p q ∧
      p ∈ DeFrancoSieveTarget.B ks (i + 1) ∧ q ∈ DeFrancoSieveTarget.B ks (i + 1) ∧
      DeFrancoSieveTarget.InInterval ks i q)
