in ← ⊑•FLines ⊑•args
in (⊢/˜2="[]"⊸⊐)↩  # remove []
in ' '⊸((⊢-˜+`×¬)∘=⊔⊢)↩  # split whitespace

Apply ← {
  ⟨d⟩𝕊𝕩:   (d-'0')+𝕩×10;
  '*'‿d𝕊𝕩: 𝕩×d-'0';
  '/'‿d𝕊𝕩: ⌊𝕩÷d-'0';
  a‿'-'‿'>'‿b𝕊𝕩: •ParseFloat a(⊢+=×b-⊣) •Fmt 𝕩;
  "oct"𝕊𝕩: 0+⟜(10⊸×)´ {0:⟨⟩; (8|𝕩)∾(𝕊⌊𝕩÷8)} 𝕩;
  "bksp"𝕊𝕩: ⌊𝕩÷10;
  "id"𝕊𝕩: 𝕩
}

in3 ← >∾⌜˜´ 3/⋈⋈¨in
•Show +´⍷⥊0 Apply´⎉1 in3

Apply2 ← {
  r ← 𝕨Apply𝕩
  r >◶r‿𝕩 9999
}

_fix ← {𝔽∘⊢⍟≢⟜𝔽_𝕣∘⊢⍟≢⟜𝔽𝕩}  # bqncrate
•Show  +´ ⍷∘∧∘⥊∘((in∾⋈"id")⊸(Apply2⌜))_fix ⟨0⟩
