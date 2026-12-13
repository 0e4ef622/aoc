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

_fix ⇐ {𝔽∘⊢⍟≢⟜𝔽_𝕣∘⊢⍟≢⟜𝔽𝕩}

MatMul ⇐ +˝∘×⎉1‿∞
Mat2Inv ⇐ {[[a,b],[c,d]]: [[d,-b],[-c,a]]÷(a×d)-(b×c)}

_unfold ⇐ {seed F _𝕣 v:
  r←⟨⟩
  {e‿v←F𝕩⋄r∾↩e⋄v}•_while_{seed≢𝕩} v
  r
}
fmtInt ⇐ {
  F ← ⌽·'0'⊸+ 10⊸(|⋈·⌊÷˜)_unfold˜⟜0
  (1+×)◶⟨'¯'∾·F-,"0",F⟩
}
