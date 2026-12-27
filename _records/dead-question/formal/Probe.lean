namespace SubstantialForms

structure Setting (Form : Type) where
  present : Form → Prop
  actualThrough : Form → Form → Prop
  substantial : Form → Prop

def Ordered {Form : Type} (s : Setting Form) : Prop :=
  ∀ f g, s.present f → s.present g → f ≠ g →
    s.actualThrough f g ∨ s.actualThrough g f

def FirstActOnly {Form : Type} (s : Setting Form) : Prop :=
  ∀ f g, s.present f → s.present g → s.actualThrough g f → ¬ s.substantial f

theorem at_most_one_substantial_form {Form : Type} (s : Setting Form)
    (hOrd : Ordered s) (hFirst : FirstActOnly s) :
    ∀ f g, s.present f → s.present g → s.substantial f → s.substantial g →
      ¬ f ≠ g := by
  intro f g hf hg sf sg hne
  cases hOrd f g hf hg hne with
  | inl h => exact hFirst g f hg hf h sg
  | inr h => exact hFirst f g hf hg h sf

def scotist : Setting Bool where
  present := fun _ => True
  actualThrough := fun g f => g = false ∧ f = true
  substantial := fun _ => True

theorem scotist_ordered : Ordered scotist := by
  intro f g _ _ hne
  cases f <;> cases g
  · exact absurd rfl hne
  · exact Or.inl ⟨rfl, rfl⟩
  · exact Or.inr ⟨rfl, rfl⟩
  · exact absurd rfl hne

theorem scotist_two_forms :
    scotist.present false ∧ scotist.present true ∧
    scotist.substantial false ∧ scotist.substantial true ∧ false ≠ true :=
  ⟨trivial, trivial, trivial, trivial, Bool.false_ne_true⟩

theorem scotist_not_firstActOnly : ¬ FirstActOnly scotist := by
  intro h
  exact h true false trivial trivial ⟨rfl, rfl⟩ trivial

def sharedHeart : Setting Bool where
  present := fun _ => True
  actualThrough := fun _ _ => False
  substantial := fun _ => True

theorem sharedHeart_firstActOnly : FirstActOnly sharedHeart := by
  intro _ _ _ _ h
  exact absurd h (fun x => x)

theorem sharedHeart_not_ordered : ¬ Ordered sharedHeart := by
  intro h
  cases h false true trivial trivial Bool.false_ne_true with
  | inl x => exact x
  | inr x => exact x

theorem sharedHeart_two_forms :
    sharedHeart.present false ∧ sharedHeart.present true ∧
    sharedHeart.substantial false ∧ sharedHeart.substantial true ∧
    false ≠ true :=
  ⟨trivial, trivial, trivial, trivial, Bool.false_ne_true⟩

structure BodyCase (Thing : Type) where
  B : Thing
  H : Thing
  thinks : Thing → Prop
  actualOfAKind : Thing → Prop
  subjectOfSoul : Thing → Prop
  completeWithoutSoul : Thing → Prop
  soulSubstantialTo : Thing → Prop

theorem second_form_of_whole_body_costs {Thing : Type} (c : BodyCase Thing)
    (hBodyActual : c.actualOfAKind c.B)
    (hBodySubject : c.subjectOfSoul c.B)
    (hBodyComplete : c.completeWithoutSoul c.B)
    (hCharacterized : ∀ x, c.actualOfAKind x → c.subjectOfSoul x → c.thinks x)
    (hHumanThinks : c.thinks c.H)
    (hOneThinker : ∀ x y, c.thinks x → c.thinks y → x = y)
    (hOutside : ∀ x, c.completeWithoutSoul x → ¬ c.soulSubstantialTo x)
    (hSoul : c.soulSubstantialTo c.H) : False := by
  have hB : c.thinks c.B := hCharacterized c.B hBodyActual hBodySubject
  have hEq : c.B = c.H := hOneThinker c.B c.H hB hHumanThinks
  have hComplete : c.completeWithoutSoul c.H := hEq ▸ hBodyComplete
  exact hOutside c.H hComplete hSoul

def componentCase : BodyCase Bool where
  B := false
  H := true
  thinks := fun _ => True
  actualOfAKind := fun _ => True
  subjectOfSoul := fun x => x = false
  completeWithoutSoul := fun x => x = false
  soulSubstantialTo := fun x => x = true

theorem componentCase_consistent :
    componentCase.actualOfAKind componentCase.B ∧
    componentCase.subjectOfSoul componentCase.B ∧
    componentCase.completeWithoutSoul componentCase.B ∧
    (∀ x, componentCase.actualOfAKind x → componentCase.subjectOfSoul x →
      componentCase.thinks x) ∧
    componentCase.thinks componentCase.H ∧
    (∀ x y, componentCase.thinks x → componentCase.thinks y →
      x = y ∨ (x = false ∧ y = true) ∨ (y = false ∧ x = true)) ∧
    (∀ x, componentCase.completeWithoutSoul x →
      ¬ componentCase.soulSubstantialTo x) ∧
    componentCase.soulSubstantialTo componentCase.H := by
  refine ⟨trivial, rfl, rfl, fun _ _ _ => trivial, trivial, ?_, ?_, rfl⟩
  · intro x y _ _
    cases x <;> cases y
    · exact Or.inl rfl
    · exact Or.inr (Or.inl ⟨rfl, rfl⟩)
    · exact Or.inr (Or.inr ⟨rfl, rfl⟩)
    · exact Or.inl rfl
  · intro x hx hs
    have h1 : x = false := hx
    have h2 : x = true := hs
    rw [h1] at h2
    exact absurd h2 Bool.false_ne_true

structure Cases (Case : Type) where
  after : Case → Prop
  before : Case → Prop
  altered : Case → Prop

def NoFormWithoutAlteration {Case : Type} (k : Cases Case) : Prop :=
  ∀ c, k.after c → ¬ k.before c → k.altered c

theorem form_was_there_before {Case : Type} (k : Cases Case)
    (hPrinciple : NoFormWithoutAlteration k) (c : Case)
    (hAfter : k.after c) (hUnaltered : ¬ k.altered c) : ¬ ¬ k.before c := by
  intro hNot
  exact hUnaltered (hPrinciple c hAfter hNot)

theorem principle_costs_the_blastomere {Case : Type} (k : Cases Case)
    (hPrinciple : NoFormWithoutAlteration k) (blastomere : Case)
    (hAfter : k.after blastomere) (hUnaltered : ¬ k.altered blastomere)
    (hOneOrganism : ¬ k.before blastomere) : False :=
  hUnaltered (hPrinciple blastomere hAfter hOneOrganism)

structure Restricted where
  k : Cases Bool
  excused : Bool → Prop

def RestrictedPrinciple (r : Restricted) : Prop :=
  ∀ c, r.k.after c → ¬ r.k.before c → r.k.altered c ∨ r.excused c

def negativeReading : Restricted where
  k := { after := fun _ => True
         before := fun c => c = false
         altered := fun _ => False }
  excused := fun c => c = true

theorem negativeReading_holds :
    RestrictedPrinciple negativeReading ∧
    negativeReading.k.before false ∧ ¬ negativeReading.k.before true := by
  refine ⟨?_, rfl, ?_⟩
  · intro c _ hNot
    cases c
    · exact absurd rfl hNot
    · exact Or.inr rfl
  · intro h
    have h' : true = false := h
    exact absurd h'.symm Bool.false_ne_true

def affirmativeReading : Restricted where
  k := { after := fun _ => True
         before := fun _ => False
         altered := fun _ => False }
  excused := fun _ => True

theorem affirmativeReading_holds :
    RestrictedPrinciple affirmativeReading ∧
    ¬ affirmativeReading.k.before false ∧ ¬ affirmativeReading.k.before true :=
  ⟨fun _ _ _ => Or.inr trivial, fun h => h, fun h => h⟩

end SubstantialForms
open SubstantialForms
-- at_most_one: satisfiable with two present forms
def okS : Setting Bool := ⟨fun _ => True, fun g f => g = false ∧ f = true, fun x => x = false⟩
example : Ordered okS ∧ FirstActOnly okS ∧ okS.present false ∧ okS.present true ∧ okS.substantial false := by
  simp [Ordered, FirstActOnly, okS]
-- presence needed
example : ∃ s : Setting Bool, Ordered s ∧ FirstActOnly s ∧ s.substantial false ∧ s.substantial true :=
  ⟨⟨fun _ => False, fun _ _ => False, fun _ => True⟩, by simp [Ordered, FirstActOnly]⟩
-- substantiality of each needed (f one way; symmetric)
example : ∃ s : Setting Bool, Ordered s ∧ FirstActOnly s ∧ (∀ x, s.present x) ∧ s.substantial false :=
  ⟨okS, by simp [Ordered, FirstActOnly, okS]⟩
-- second_form: conjunction with switch i dropped; each drop satisfiable
def Hyp (c : BodyCase Bool) (i : Nat) : Prop :=
  (i ≠ 1 → c.actualOfAKind c.B) ∧ (i ≠ 2 → c.subjectOfSoul c.B) ∧ (i ≠ 3 → c.completeWithoutSoul c.B) ∧
  (i ≠ 4 → ∀ x, c.actualOfAKind x → c.subjectOfSoul x → c.thinks x) ∧ (i ≠ 5 → c.thinks c.H) ∧
  (i ≠ 6 → ∀ x y, c.thinks x → c.thinks y → x = y) ∧
  (i ≠ 7 → ∀ x, c.completeWithoutSoul x → ¬ c.soulSubstantialTo x) ∧ (i ≠ 8 → c.soulSubstantialTo c.H)
abbrev T : Bool → Prop := fun x => x = true
abbrev F : Bool → Prop := fun x => x = false
abbrev N : Bool → Prop := fun _ => False
-- fields: B H thinks actual subject complete soul
example : Hyp ⟨false, true, T, N, F, F, T⟩ 1 := by simp [Hyp]
example : Hyp ⟨false, true, T, F, N, F, T⟩ 2 := by simp [Hyp]
example : Hyp ⟨true, true, T, T, T, N, T⟩ 3 := by simp [Hyp]
example : Hyp ⟨false, true, T, F, F, F, T⟩ 4 := by simp [Hyp]
example : Hyp ⟨false, true, F, F, F, F, T⟩ 5 := by simp [Hyp]
example : Hyp componentCase 6 := by simp [Hyp, componentCase]
example : Hyp ⟨true, true, T, T, T, T, T⟩ 7 := by simp [Hyp]
example : Hyp ⟨true, true, T, T, T, T, N⟩ 8 := by simp [Hyp]
-- componentCase violates hOneThinker; its replacement clause is a fact about Bool
example : ¬ ∀ x y, componentCase.thinks x → componentCase.thinks y → x = y :=
  fun h => Bool.false_ne_true (h false true trivial trivial)
example : ∀ x y : Bool, x = y ∨ (x = false ∧ y = true) ∨ (y = false ∧ x = true) := by decide
example : ¬ componentCase.subjectOfSoul componentCase.H ∧ componentCase.B ≠ componentCase.H := by simp [componentCase]
-- the two Cases theorems have the same type up to unfolding ¬
example {C : Type} (k : Cases C) (h : NoFormWithoutAlteration k) (c : C) (a : k.after c) (u : ¬ k.altered c) :
  ¬ ¬ k.before c := principle_costs_the_blastomere k h c a u
example {C : Type} (k : Cases C) (h : NoFormWithoutAlteration k) (c : C) (a : k.after c) (u : ¬ k.altered c)
  (o : ¬ k.before c) : False := form_was_there_before k h c a u o
-- principle_costs: each of four needed (Unit; fields after before altered)
abbrev t : Unit → Prop := fun _ => True
abbrev n : Unit → Prop := fun _ => False
example : (⟨t,n,n⟩ : Cases Unit).after () ∧ ¬ (⟨t,n,n⟩ : Cases Unit).altered () ∧ ¬ (⟨t,n,n⟩ : Cases Unit).before () := ⟨trivial, fun h => h, fun h => h⟩
example : NoFormWithoutAlteration (⟨n,n,n⟩ : Cases Unit) ∧ ¬ n () ∧ ¬ n () := by simp [NoFormWithoutAlteration]
example : NoFormWithoutAlteration (⟨t,n,t⟩ : Cases Unit) ∧ t () ∧ ¬ n () := by simp [NoFormWithoutAlteration]
example : NoFormWithoutAlteration (⟨t,t,n⟩ : Cases Unit) ∧ t () ∧ ¬ n () := by simp [NoFormWithoutAlteration, t]
-- readings
example : ¬ NoFormWithoutAlteration negativeReading.k := by simp [NoFormWithoutAlteration, negativeReading]
example : ¬ NoFormWithoutAlteration affirmativeReading.k := by simp [NoFormWithoutAlteration, affirmativeReading]
example (k : Cases Bool) : RestrictedPrinciple ⟨k, fun _ => True⟩ := fun _ _ _ => Or.inr trivial
example (k : Cases Bool) : RestrictedPrinciple ⟨k, fun c => ¬ k.before c⟩ := fun _ _ h => Or.inr h
example (k : Cases Bool) : RestrictedPrinciple ⟨k, fun _ => False⟩ ↔ NoFormWithoutAlteration k := by
  simp [RestrictedPrinciple, NoFormWithoutAlteration]
example : ∀ x, ¬ negativeReading.k.before x ↔ negativeReading.excused x := by simp [negativeReading]
