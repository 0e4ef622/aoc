⟨S⇐Split,Dbg,MatMul,Mat2Inv⟩ ← •Import "../util.bqn"
PF ← •ParseFloat
in ← •FLines ⊑•args

adjl ← (⊑∾PF¨∘(','⊸S)∘(1⊸⊑))¨ ∧PF⌾⊑¨ '-'⊸S¨ in
n ← 1+⌈´⌈´¨adjl
adjm ← n‿n⥊0  # adjacency matrix
{
  adjm 1¨⌾((1↓𝕩)⊸⊏)⌾((⊑𝕩)⊸⊏)↩
}¨adjl
adjm ↩ adjm ∨ ⍉adjm

corner_msk ← 2=+˝adjm

# Part 1:
•Show {
  v ← corner_msk
  # BFS until there's only one newly visited node
  ⊑⟨1⟩⊐˜⥊{
    c ← (¬v) ∧ ∨˝𝕩/adjm
    v ↩ c∨v
    c
  }•_while_{1<+´⥊𝕩} v
}

# Part 2:
# Recover the grid structure by assigning coordinates to every node
{
  # "adjm"Dbg adjm ← adjm
  deg ← +˝adjm
  coords ← n‿2⥊0
  nextrow ← ⟨⟩
  # Get the first row
  { c‿i‿x:
    coords 0‿i⌾(x⊸⊏)↩
    e ← x/∘⊏adjm
    e ↩ (⍋e⊏deg) ⊏ e
    deg -⟜1⌾(e⊸⊏)↩
    adjm 0¨⌾(x⊸⊏)˘↩
    nextrow∾↩¯1⊑e
    (2=≠e)‿(i+1)‿(⊑e)
  }•_while_⊑ 1‿0∾⊑/corner_msk

  # Do the rest of the rows
  { row‿i:
    nextrow ← ∾´/∘⊏⟜adjm¨ row
    adjm 0¨⌾(row⊸⊏)˘↩
    (↕≠row) {coords i‿𝕨⌾(𝕩⊸⊏)↩}¨ row
    # "nextrow"Dbg ((∊nextrow)∧¬nextrow ∊ row) / nextrow
    # "nextrow"Dbg nextrow ((∊∘⊣∧¬∘∊)/⊣) row
    (nextrow (⊣/˜∊∘⊣∧¬∘∊) row)‿(i+1)
  }•_while_(×·≠⊑) nextrow‿1

  g1‿g2‿g3 ← <˘ 1‿2‿3 ⊏ coords
  m1 ← Mat2Inv ⍉[g2-g1,g3-g1]
  f1‿f2‿f3 ← ⟨47‿30,29‿59,56‿35⟩
  m2 ← ⍉[f2-f1,f3-f1]
  Col ← ∘‿1⊸⥊
  •Out ','S⁼•Fmt¨⌊0.5+⥊(Col f1) + m2 MatMul m1 MatMul (Col g1)-˜2026⊏coords
}
