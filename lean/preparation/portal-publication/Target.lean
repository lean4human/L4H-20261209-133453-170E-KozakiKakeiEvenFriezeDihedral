import Mathlib

abbrev KozakiKakeiEvenFrieze.K := RatFunc ℂ
abbrev KozakiKakeiEvenFrieze.Col (m : ℕ) := Fin (2 * m)
abbrev KozakiKakeiEvenFrieze.Chart (R : Type*) (m : ℕ) :=
  Matrix (Fin 2) (KozakiKakeiEvenFrieze.Col m) R

def KozakiKakeiEvenFrieze.first {m : ℕ} (hm : 2 ≤ m) : KozakiKakeiEvenFrieze.Col m :=
  ⟨0, by omega⟩

def KozakiKakeiEvenFrieze.second {m : ℕ} (hm : 2 ≤ m) : KozakiKakeiEvenFrieze.Col m :=
  ⟨1, by omega⟩

def KozakiKakeiEvenFrieze.third {m : ℕ} (hm : 2 ≤ m) : KozakiKakeiEvenFrieze.Col m :=
  ⟨2, by omega⟩

def KozakiKakeiEvenFrieze.last {m : ℕ} (hm : 2 ≤ m) : KozakiKakeiEvenFrieze.Col m :=
  ⟨2 * m - 1, by omega⟩

open KozakiKakeiEvenFrieze

/-- The determinant with columns in the indicated order. -/
def KozakiKakeiEvenFrieze.minor {m : ℕ} {R : Type*} [CommRing R]
    (Z : Chart R m) (i j : Col m) : R :=
  Z 0 i * Z 1 j - Z 1 i * Z 0 j

def KozakiKakeiEvenFrieze.Admissible {m : ℕ} {R : Type*} [CommRing R]
    (Z : Chart R m) : Prop :=
  ∀ i j, i ≠ j → minor Z i j ≠ 0

def KozakiKakeiEvenFrieze.reorder {m : ℕ} {R : Type*} (σ : Equiv.Perm (Col m))
    (Z : Chart R m) : Chart R m :=
  fun a i => Z a (σ i)

/-- The paper's double normal form, with the closing minor ordered first, last. -/
def KozakiKakeiEvenFrieze.Normalized {m : ℕ} (hm : 2 ≤ m) (Z : Chart K m) : Prop :=
  Admissible Z ∧
    Z 0 (first hm) = 0 ∧ Z 1 (first hm) = -1 ∧
    Z 0 (second hm) = 1 ∧ Z 1 (second hm) = 0 ∧
    Z 0 (third hm) = 1 ∧ Z 1 (third hm) = 1 ∧
    (∀ (i : Col m) (hi : i.val + 1 < 2 * m), minor Z i ⟨i.val + 1, hi⟩ = 1) ∧
    minor Z (first hm) (last hm) = 1

def KozakiKakeiEvenFrieze.MatEquivalent {m : ℕ} (W Z : Chart K m) : Prop :=
  ∃ (L : (Matrix (Fin 2) (Fin 2) K)ˣ) (d : Col m → Kˣ),
    W = (L.val * Z) * Matrix.diagonal (fun i => (d i).val)

def KozakiKakeiEvenFrieze.Allowable {m : ℕ} (hm : 2 ≤ m) (σ : Equiv.Perm (Col m)) : Prop :=
  ∀ Z : Chart K m, Normalized hm Z →
    ∃! W, Normalized hm W ∧ MatEquivalent W (reorder σ Z)

def KozakiKakeiEvenFrieze.Dihedral {m : ℕ} (σ : Equiv.Perm (Col m)) : Prop :=
  ∃ a : Col m, (∀ i, σ i = a + i) ∨ (∀ i, σ i = a - i)

/-- Kozaki–Kakei, arXiv:2611.25785v1, Conjecture 13. -/
def wishpool_target_prop : Prop :=
  ∀ (m : ℕ) (hm : 2 ≤ m), m ≠ 3 →
    ∀ σ : Equiv.Perm (Col m), Allowable hm σ ↔ Dihedral σ
