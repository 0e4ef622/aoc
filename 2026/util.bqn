Dbg ⇐ { name𝕊v:
  f ← •Fmt v
  (⊑(@+10)∊f)◶{•Out name∾": "∾𝕩}‿{•Out name∾':' ⋄ •Out 𝕩} f
  v
}

Split ⇐ {
  𝕨𝕊𝕩: 𝕨((⊢-˜+`×¬)∘=⊔⊢)𝕩;
  𝕨𝕊⁼𝕩: ∾⟜𝕨⊸∾´𝕩
}

# Use 𝕨 as a mask to group 𝕩. i.e., group consecutive runs of 1.
MaskGroup ⇐ (¬-˜⊢×·+`»⊸>)⊸⊔

MatMul ⇐ +˝∘×⎉1‿∞
Mat2Inv ⇐ {[[a,b],[c,d]]: [[d,-b],[-c,a]]÷(a×d)-(b×c)}
