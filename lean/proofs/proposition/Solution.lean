-- trureturing-ref: f756fd7a6fd9869b09ad875b9114a42b6a8d663d
import Target
import D5.S3.Arith.Primes.DeFrancoTwinPrimeAnalogue

open D5.S3.Arith.Primes.DeFrancoTwinPrimeAnalogue in
private theorem positiveStageAgreement (ks : List ℕ) (j : ℕ) :
    DeFrancoSieveTarget.M ks (j + 1) = M ks (j + 1) ∧
    DeFrancoSieveTarget.A ks (j + 1) = A ks (j + 1) ∧
    DeFrancoSieveTarget.B ks (j + 1) = B ks (j + 1) := by
  induction j with
  | zero => exact ⟨rfl, rfl, rfl⟩
  | succ j ih =>
      obtain ⟨hm, _, hb⟩ := ih
      have hmNext : DeFrancoSieveTarget.M ks (j + 2) = M ks (j + 2) := by
        change DeFrancoSieveTarget.M ks (j + 1) * (DeFrancoSieveTarget.B ks (j + 1)).prod id =
          M ks (j + 1) * (B ks (j + 1)).prod id
        rw [hm, hb]
      have haNext : DeFrancoSieveTarget.A ks (j + 2) = A ks (j + 2) := by
        change Finset.image₂ (fun b r => b + r * DeFrancoSieveTarget.M ks (j + 1))
            (DeFrancoSieveTarget.B ks (j + 1))
            (Finset.range (DeFrancoSieveTarget.M ks (j + 2) / DeFrancoSieveTarget.M ks (j + 1))) =
          Finset.image₂ (fun b r => b + r * M ks (j + 1)) (B ks (j + 1))
            (Finset.range (M ks (j + 2) / M ks (j + 1)))
        rw [hm, hb, hmNext]
      refine ⟨hmNext, haNext, Finset.ext fun x => ?_⟩
      have hTargetMem :
          x ∈ DeFrancoSieveTarget.B ks (j + 2) ↔
            x ∈ DeFrancoSieveTarget.A ks (j + 2) ∧
              ∀ k ∈ (DeFrancoSieveTarget.B ks (j + 1)).erase 1, ¬ k ∣ x :=
        Finset.mem_filter
      have hSourceMem :
          x ∈ B ks (j + 2) ↔
            x ∈ A ks (j + 2) ∧ ∀ k ∈ (B ks (j + 1)).erase 1, ¬ k ∣ x :=
        Finset.mem_filter
      apply hTargetMem.trans
      simpa only [haNext, hb] using hSourceMem.symm

open D5.S3.Arith.Primes.DeFrancoTwinPrimeAnalogue in
theorem wishpool_solution : wishpool_target_prop := by
  intro ks i hks hi
  cases i with
  | zero => omega
  | succ j =>
      have hks' : Admissible ks := hks
      obtain ⟨p, q, hAnalogue, hpSurvives, hqSurvives, hpLower, hpq, hqUpper⟩ :=
        (exists_twin_prime_analogue hks' hi).1
      obtain ⟨hpPrime, hqPrime, hpCandidate, hqCandidate, r, t₁, t₂, hWitness⟩ := hAnalogue
      obtain ⟨hm, ha, _⟩ := positiveStageAgreement ks j
      obtain ⟨hmNext, haNext, hbNext⟩ := positiveStageAgreement ks (j + 1)
      have hPair : DeFrancoSieveTarget.TwinPrimeAnalogue ks (j + 1) p q := by
        refine ⟨hpPrime, hqPrime, ?_, ?_, r, t₁, t₂, ?_⟩
        · simpa only [ha, haNext] using hpCandidate
        · simpa only [haNext] using hqCandidate
        · exact hWitness
      have hInterval : DeFrancoSieveTarget.InInterval ks (j + 1) q := by
        unfold DeFrancoSieveTarget.InInterval
        rw [hm, hmNext]
        exact Finset.mem_Icc.mpr ⟨(hpLower.trans hpq).le, hqUpper.le⟩
      refine ⟨⟨p, q, hPair, hInterval⟩, ⟨p, q, hPair, ?_, ?_, hInterval⟩⟩
      · simpa only [hbNext] using hpSurvives
      · simpa only [hbNext] using hqSurvives
