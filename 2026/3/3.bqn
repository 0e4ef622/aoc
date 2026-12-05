in ← >•FLines ⊑•args
h‿w ← ≢in

# part 1
•Show +´{
  n ← 𝕩
  +´⥊{"####"≡⥊(∾⌜˜0‿(n-1)) ⊑⌜ ⋈ 𝕩}˘˘ n‿n↕in
}¨1↓1+↕h


# check every pair of # coords
# •Show a ← >('#'=in) /○⥊ ↕≢in
coords ← ('#'⊸= /○⥊ ↕∘≢)in
pairs ← >(¬⍒⌾⋈)˝¨⊸/⥊≍⌜˜ coords
# pairs_slow ← >>∾´(<˘⋈¨¨1↓↓) coords
⋈
•Show ÷⟜2+´{[a,b]:
  v ← b-a
  p ← ⌽-⌾⊑v
  c ← a+p
  d ← c+v
  { ∧´∧´(0⊸≤∧<⟜(≢in)) c‿d ? "##" ≡ c‿d⊑¨<in ; 0 }  # index directly
  # c‿d ≡ (¯1+coords⍋c‿d)⊏coords  # binary search
}˘pairs
