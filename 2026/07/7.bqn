Dbg‿Split ← •Import "../util.bqn"

in ← •FLines⊑•args
# •Show ∘‿1⥊in
names ← (0⊸≤∧<⟜26)∘(-⟜'A')⊸((¬-˜⊢×·+`»⊸>)⊸⊔)¨in
nums  ← (∊⟜"-0123456789")⊸((¬-˜⊢×·+`»⊸>)⊸⊔)¨in
nums ↩ •ParseFloat¨¨nums

uniq ← ∧⍷∾´names
ids ← 1-˜uniq⊸⍋¨names
shovel ← 1-˜⊑uniq⍋<"SHOVEL"
loc ← (≠uniq)‿2⥊@
ids ×∘≠∘⊢◶@‿{
  ⟨w⟩S𝕩: loc 𝕩⌾(w⊸⊏)↩; @
}¨ nums

rest ← 1≠≠¨ids
ids‿nums ↩ rest⊸/¨ids‿nums

{ 𝕩:
  ids {
    b‿a𝕊off: @≠⊑a⊏loc ?
      loc (off+a⊏loc)⌾(b⊸⊏)↩ ⋄ @;
    a‿b‿c𝕊𝕩: ∧´@≠⊑˘b‿c⊏loc ?
      loc (2÷˜+˝b‿c⊏loc)⌾(a⊸⊏)↩ ⋄ @;
    @
  }¨ nums
  @=⊑shovel⊏loc
}•_while_⊢ 1

# Part 1
•Out ','Split⁼•Fmt¨shovel⊏loc
