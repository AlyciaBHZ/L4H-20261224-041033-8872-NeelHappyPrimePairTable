import Mathlib.Data.Nat.Prime.Defs
import Mathlib.Data.Nat.Digits.Defs
import Mathlib.Logic.Function.Iterate

def neelStep (n : ℕ) : ℕ := ((Nat.digits 10 n).map (fun x => x ^ 2)).sum

def neelHappy (n : ℕ) : Prop := ∃ k : ℕ, neelStep^[k] n = 1

def neelPair (p : ℕ) : Prop :=
  p.Prime ∧ (p + 6).Prime ∧ (∀ t : ℕ, p < t → t < p + 6 → ¬ t.Prime) ∧
  neelHappy p ∧ neelHappy (p + 6) ∧ (neelStep p).Prime ∧ (neelStep (p + 6)).Prime

def neelStarts : List ℕ :=
  [2333,3323,12143,21143,21341,23893,30097,32303,33023,123401,213223,
   221233,230303,238093,245783,254873,278543,280933,289033,300233,
   302411,302983,304211,312401,323003,329083,336397,340121,342101,344963,396443,398023,401231,413201,475283,478253,
   482753,566653,574283]

def wishpool_target_prop : Prop :=
  ((List.range 611954).filter (fun n => decide n.Prime)).length = 50000 ∧
  Nat.Prime 611953 ∧
  (∀ p : ℕ, p + 6 ≤ 611953 → (neelPair p ↔ p ∈ neelStarts)) ∧
  neelStep 2333 = 31 ∧ neelStep 2339 = 103 ∧
  neelStep 31 = 10 ∧ neelStep 103 = 10 ∧ neelStep 10 = 1 ∧ neelStep 1 = 1 ∧
  Nat.Prime 3301 ∧ Nat.Prime 3307 ∧ (∀ t : ℕ, 3301 < t → t < 3307 → ¬ t.Prime) ∧
  neelHappy 3301 ∧ ¬ neelHappy 3307 ∧ ¬ neelPair 3301
