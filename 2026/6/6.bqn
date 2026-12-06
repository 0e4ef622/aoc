⟨S⇐Split⟩ ← •Import "../util.bqn"
MatMul ← +˝∘×⎉1‿∞
PF ← •ParseFloat
in ← •FLines ⊑•args

•Show∘‿1⥊ in ↩ (⊑∾PF¨∘(','⊸S)∘(1⊸⊑))¨ ∧PF⌾⊑¨ ('-'⊸S)¨ in
•Show n ← ⌈´⌈´¨in
adj ← n‿n⥊0  # adjacency matrix
{
  adj 1¨⌾((1↓𝕩)⊸⊏)⌾((⊑𝕩)⊸⊏)↩
}¨in-1
adj ↩ adj ∨ ⍉adj

# initialize mask of visited with the corners
v ← ∘‿1⥊2=+˝adj

# BFS until there's only one newly visited node
•Show 1+⊑⟨1⟩⊐˜⥊{
  c ← (¬v) ∧ ×adj MatMul 𝕩
  v ↩ c∨v
  c
}•_while_{1<+´⥊𝕩} v
