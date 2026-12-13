import Rainbow.Ports100
import Rainbow.Compose100

/-! On the interpolants not even one edge passes the original
last-layer test. The new obstruction uses an entire chain of bridges. -/
open Finset
namespace Rainbow.Substitution
open Spectrum Profile PruneRank ChainRate
variable {P : Profile} {a x i j d q r t : ℕ} {z : ℕ × ℕ}

lemma privateSide (pos : 0 < x) (e : P.Edge line (a,x) z) :
    a < P.m ∧ ∃ y, loose (P.len a) x y ∧ z = P.atArm a y := by
  rcases e with ⟨_,_,_,_,_,eq,_⟩|⟨b,hb,u,v,l,eq,ez⟩
  · have h : x=0 := congrArg Prod.snd eq
    omega
  have h : x=u := (congrArg Prod.snd eq).trans (second ..)
  subst u
  rw [atArm,if_neg pos.ne'] at eq
  have h : a=b := congrArg Prod.fst eq
  subst b
  exact ⟨hb,v,l,ez⟩

lemma privateHub (pos : 0 < x) (h : Hub P.vertices (P.Edge line) (a,x)) :
    x%2=0 ∧ x < 2*P.len a := by
  have m : x≠0 ∧ a < P.m ∧ x ≤ 2*P.len a :=
    (member h.1).resolve_left fun z => pos.ne' z.1
  by_contra bad
  apply h.2
  let k := (x-1)/2
  refine ⟨P.atArm a (2*k),arm_in m.2.1 (by unfold k;omega),?_⟩
  intro y z tri
  obtain ⟨_,u,⟨ne,l,hl,e,f,g,p⟩,hy⟩ := privateSide pos tri.2.2.2.1
  obtain ⟨_,v,⟨ne',b,hb,s,t,d,r⟩,hz⟩ := privateSide pos tri.2.2.2.2.1
  have uv : u ≠ v := by
    intro eq
    have same := hy.trans ((congrArg (P.atArm a) eq).trans hz.symm)
    exact P.loop line_loop z (same ▸ tri.2.2.2.2.2)
  rw [hy,hz]
  exact (show 2*k=u ∨ 2*k=v by unfold k;omega).imp (congrArg _) (congrArg _)

theorem privateDepth (pos : 0 < x) (h : Deep P.vertices (P.Edge line) d (a,x)) :
    x + 2*d < 2*P.len a := by
  induction d generalizing x with
  | zero => simpa using (privateHub pos h.hub).2
  | succ d ih =>
    have even := (privateHub pos h.hub).1
    obtain ⟨_,v,w,ne,⟨hv,_,tv⟩,hw,_,tw⟩ := deep_step.mp h
    obtain ⟨_,u,⟨p,i,_,lo,hi,l,t⟩,eq⟩ := privateSide pos tv.2.2.2.1
    obtain ⟨_,z,⟨g,j,_,low,high,b,s⟩,eq'⟩ := privateSide pos tw.2.2.2.1
    have uz : u ≠ z := fun e => ne (eq.trans ((congrArg (P.atArm a) e).trans eq'.symm))
    have side (y : ℕ) (k : Deep P.vertices (P.Edge line) d (P.atArm a y)) :
        y%2=0 ∧ (y>0 → y+2*d < 2*P.len a) := by
      by_cases h : y=0
      · omega
      rw [atArm,if_neg h] at k
      exact ⟨(privateHub (by omega) k.hub).1,fun py => ih py k⟩
    have := side u (eq ▸ hv)
    have right := side z (eq' ▸ hw)
    omega

lemma owner (pos : 0 < x) (e : P.Edge line (a,x) (base i)) :
    a < P.m ∧ i = P.parent a := by
  obtain ⟨h,y,_,eq⟩ := privateSide pos e
  have z : 0=y := (congrArg Prod.snd eq).trans (second ..)
  rw [← z,atArm,if_pos rfl] at eq
  exact ⟨h,congrArg Prod.fst eq⟩

lemma noBaseTriangle (h : Triangle P.vertices (P.Edge line) (base i) (base j) z) : False := by
  have e := base_adj h.2.2.2.1
  obtain ⟨a,x⟩ := z
  by_cases z : x=0
  · subst x
    have b := base_adj (i:=i) (j:=a) h.2.2.2.2.1
    have d := base_adj (i:=j) (j:=a) h.2.2.2.2.2
    unfold line at *
    omega
  have b := owner (i:=i) (Nat.pos_of_ne_zero z) (P.symm line_sym _ _ h.2.2.2.2.1)
  have d := owner (i:=j) (Nat.pos_of_ne_zero z) (P.symm line_sym _ _ h.2.2.2.2.2)
  unfold line at e
  omega

theorem terminalOnly (hq : 3 ≤ q) (hr : 2 ≤ r) (ht : t ≤ r)
    (h : Deep (bundle q r t).vertices ((bundle q r t).Edge line) (r-1) (a,x)) :
    x=0 ∧ EndPoint q a := by
  let P := bundle q r t
  have short : P.Bounded r := (pathFrame (by omega : 1 ≤ q) (by omega : 1 ≤ r) ht).bounded
  have hx : x=0 := by
    by_contra ne
    have m := (member h.hub.1).resolve_left (fun z => ne z.1)
    have high := privateDepth (Nat.pos_of_ne_zero ne) h
    have bound := short _ m.2.1
    unfold P at bound
    have even := (privateHub (Nat.pos_of_ne_zero ne) h.hub).1
    omega
  subst x
  refine ⟨rfl,?_⟩
  rw [show r-1=r-2+1 by omega] at h
  obtain ⟨_,⟨b,y⟩,_,_,⟨hv,_,tr⟩,_⟩ := deep_step.mp h
  have pos : 0 < y := Nat.pos_of_ne_zero fun e => noBaseTriangle (i:=a) (j:=b) (e ▸ tr)
  have key := owner (i:=a) pos (P.symm line_sym _ _ tr.2.2.2.1)
  have depth := privateDepth pos hv
  have ev := (privateHub pos hv.hub).1
  rw [key.2]
  change EndPoint q (b/4)
  by_contra bad
  simp only [bundle,if_neg bad] at depth
  split at depth <;> omega

theorem strict (hq : 3 ≤ q) (hr : 2 ≤ r) (ht : t ≤ r) :
    Conflict (bundle q r t).vertices ((bundle q r t).Edge line) r ∧
    Silent (deepSet (bundle q r t).vertices ((bundle q r t).Edge line) (r-1))
      ((bundle q r t).Edge line) := by
  have f := pathFrame (by omega : 1 ≤ q) (by omega : 1 ≤ r) ht
  have sub : range 3 ⊆ range q := range_mono hq
  have many : ¬ FewEdges (range q) line := fun z =>
    line_many fun a ha b hb e v hv w hw => z a (sub ha) b (sub hb) e v (sub hv) w (sub hw)
  refine ⟨blockade (by omega) f.sub f.held many,?_⟩
  rintro ⟨a,x⟩ hx ⟨b,y⟩ hy g
  obtain ⟨rfl,u⟩ := terminalOnly hq hr ht (mem_deep.mp hx)
  obtain ⟨rfl,v⟩ := terminalOnly hq hr ht (mem_deep.mp hy)
  have e := base_adj (i:=a) (j:=b) g
  unfold EndPoint at u v
  unfold line at e
  omega

end Rainbow.Substitution
