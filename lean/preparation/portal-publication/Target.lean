import Mathlib

/-- Binary words of length `N` with exactly `L` zeros. -/
def chervovFourVertex (L N : ℕ) (word : List Bool) : Prop :=
  word.length = N ∧ word.count false = L

def chervovFourCenter (L N : ℕ) : List Bool :=
  List.replicate L false ++ List.replicate (N - L) true

/-- A move rotates one in-bounds four-letter window one place in the fixed direction. -/
def chervovFourStep (left : Bool) (x y : List Bool) : Prop :=
  ∃ i : ℕ, i + 4 ≤ x.length ∧
    y = x.take i ++ ((x.drop i).take 4).rotate (if left then 1 else 3) ++ x.drop (i + 4)

def chervovFourReach (left : Bool) : ℕ → List Bool → List Bool → Prop
  | 0, x, y => y = x
  | m + 1, x, y => chervovFourReach left m x y ∨
      ∃ z, chervovFourReach left m x z ∧ chervovFourStep left z y

def chervovFourDiameterBounds (left : Bool) (L N : ℕ) : Set ℕ :=
  {m | ∀ x y, chervovFourVertex L N x → chervovFourVertex L N y →
    chervovFourReach left m x y}

def chervovFourCenterBounds (left : Bool) (L N : ℕ) : Set ℕ :=
  {m | ∀ y, chervovFourVertex L N y →
    chervovFourReach left m (chervovFourCenter L N) y}

/-- The printed period-three expression for consecutive four-cycles. -/
def chervovFourFormula (L N : ℕ) : ℕ :=
  let t := N - (L + 1)
  if t ≤ 2 then L + t
  else L * (2 + (t - 3) / 3) + (if t % 3 = 2 then 1 else 0)

/-- The printed four-cycle clause with one fixed direction and one fixed distance statistic. -/
def wishpool_target_prop : Prop :=
  ∃ left : Bool,
    (∀ L N : ℕ, 4 < N → L + 1 ≤ N →
      IsLeast (chervovFourDiameterBounds left L N) (chervovFourFormula L N)) ∨
    (∀ L N : ℕ, 4 < N → L + 1 ≤ N →
      IsLeast (chervovFourCenterBounds left L N) (chervovFourFormula L N))
