in ← '?'(⊢+=×' '-⊣)¨•FLines⊑•args
# •Show ∘‿1⥊in

Test ← {
  C ← (∨○(0⊸=)∨=)◶∞‿⌈
  ∧´∞≠C¨˝ ↑‿𝕩⥊𝕨
}

# P1 ← {1+⊑⊐⟜1 {𝕩⊸Test¨ 1+↕≠𝕩} 𝕩-' '}
P1 ← {(𝕩-' ') {𝕩+1}•_while_{𝕩=≠𝕨 ? 0 ; ¬𝕨 Test 𝕩} 1}
•Show +´P1¨ in
•Show P1 ∾´in
