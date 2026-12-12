⟨Dbg⟩ ← •Import "../util.bqn"
in ← •ParseFloat⎊⊑¨¨∊⟜"+-<>0123456789"⊸((¬-˜⊢×·+`»⊸>)⊸⊔)¨•FLines⊑•args
•Show 2026{
  ·𝕊'+'‿n: 𝕨+n;
  ·𝕊n‿'-': n-𝕨;
  ·𝕊a‿b‿c‿m: 𝕨 (c='<')◶>‿< m ? 𝕨𝕊a‿b;
  𝕨
}˜´⌽in

# inclusive intervals
Unify ← {
  0=≠𝕩 ? 𝕩;
  x ← ∧𝕩
  o ← [⊏x]
  { l‿r: l≤1+¯1‿1⊑o ? o r⊸⌈⌾(¯1‿1⊸⊑)↩ ⋄ @;
    o∾↩𝕩 ⋄ @
  }˘1↓x
  o
}
Cut ← { # lt_index‿gte_index ← index Cut intervals
  i ← ⊑𝕩⍋⟨𝕨,𝕨-1⟩
  w←𝕨
  i>0 ?
    lt ← i↑𝕩
    ov ← {w≤r←¯1‿1⊑lt ? ⟨w,r⟩; ↕0‿2}
    lt ⌊⟜(w-1)⌾(¯1‿1⊸⊑)↩
    lt‿(ov∾i↓𝕩)
  ; ⟨↕0‿2,𝕩⟩

}
Intersect ← ∾{·𝕊l‿r: <1⊑l Cut⊑(r+1)Cut𝕨}⎉∞‿1

Fw ← {
  ·𝕊'+'‿n: 𝕨+n;
  ·𝕊n‿'-': ⌽˘n-𝕨
}
ivs ← [⋈˜2026](Unify∘{
  ·𝕊'+'‿n: 𝕨-n;
  ·𝕊n‿'-': ⌽˘n-𝕨;
  ·𝕊a‿b‿c‿m:
    ch‿id ← ≍¨(⊑"<>"⊐c)⊑⟨⟨⟨¯∞,m-1⟩,m‿∞⟩,⟨⟨m+1,∞⟩,¯∞‿m⟩⟩
    ch ↩ ch Fw a‿b
    (𝕨 Intersect id)∾((𝕨 Intersect ch) 𝕊 a‿b)
})˜´in
•Show +´(1+-˜)´˘ ivs
