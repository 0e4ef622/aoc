⟨Dbg⟩ ← •Import "../util.bqn"

lf←@+10
in ← •FChars⊑•args
sec ← ¬»⊸∨⍟2 (≠in)↑(3⥊lf)⍷in
in ↩ sec (¬-˜⊢×·+`»⊸>)⊸⊔ in
in {(¬»⊸∨ (≠𝕩)↑(2⥊lf)⍷𝕩) (¬-˜⊢×·+`»⊸>)⊸⊔ 𝕩}¨↩
in {name‿recur‿mund:
  n ← 1++´recur=lf
  R ← n‿n⊸⥊ lf⊸≠⊸/
  ⟨6⊑name,R recur,R mund⟩}¨↩
in (⍋⊑¨)⊸⊏↩
n ← ≠1⊑⊑in
# "⍉≍in"Dbg ⍉≍in
# "n"Dbg n

# dist_array ← adjlist Dist start
Dijk ← { g𝕊s:
  dist ← 0⌾(s⊸⊑)∞¨g
  { 𝕊q:
    i ← ⊑q
    q ↩ 1↓q
    e ← i⊑g
    { ch‿d:
      nd ← d+i⊑dist
      nd<ch⊑dist ?
        dist nd⌾(ch⊸⊑)↩
        q ∾↩ ch
      @; @
    }˘e
    ⍷(⍋⊏⟜dist)⊸⊏q # we have min-heap at home
  }•_while_(×≠) ⟨s⟩
  dist
}
# g←⟨
#   [[1,7],[2,9],[5,14]],
#   [[0,7],[2,10],[3,15]],
#   [[0,9],[1,10],[3,11],[5,2]],
#   [[1,15],[2,11],[4,6]],
#   [[3,6],[5,9]],
#   [[0,14],[2,2],[4,9]]
# ⟩
# •Show g Dijk 0

# ULRD
GridToGraph ← { 𝕊m:
  m '.'⊸=↩
  (↕n×n) { 𝕨⊑⥊m ?
    >⋈⟜1¨𝕩/𝕨+⟨-n,¯1,1,n⟩;
    ↕0‿2
  }¨ ⥊<˘˘⍉>{𝕏m}¨⟨»,»˘,«˘,«⟩
}
# •Show n‿n⥊(↕n×n)⋈¨GridToGraph 2⊑¯1⊑in
n2 ← 2÷˜n-1
square_edge ← ⟨n2,n2×n,¯1+n+n2×n,n2+n×n-1⟩
mund ← GridToGraph∘(2⊸⊑)¨in
# •Show n‿n⥊(↕n×n)⋈¨⊑mund
# {•Show n‿n⥊𝕩 Dijk ⊑square_edge}¨mund
d0 ← 0¨⌾(0‿0⊸⍉)˘1+>mund {square_edge⊏𝕨 Dijk 𝕩}⌜ square_edge
# "<˘d0"Dbg <˘d0
# pretty ← " ┌┐!─!!┬│!!!!!!!└!🮩!!!!!!├!!!!!!┘🮨!!!!!!!!┤!!!!!!!!!┴!!!!!!!!!!┼"
# lol ← pretty⊏˜{𝕨+𝕩×2}´∘⌽˘∞≠{∾(1+↕4)<∘↓˘𝕩}˘d0
# "pretty"Dbg ↑‿2⥊{lol⊏˜in⍋𝕩}⌾(1⊸⊑)¨in

m ← 1+2×n
RecurToGraph ← { g𝕊d:
  rg ← (2×n+n×n)⥊⟨↕0‿2⟩        #    | | | | |
  (↕⋈˜n) { ⟨r,c⟩𝕊𝕩:            #    . . . . .
    id ← ⊑in⍋𝕩                 #  -. . . . . .
    nodes ← c+⟨0,n,n+1,m⟩+r×m  #    . . . . .
    (id⊏d) { ·𝕊a‿b:            #  -. . . . . .
      (𝕨≠∞)∧𝕨≠0 ?              #    . . . . .
        # "abw"Dbg a‿b‿𝕨
        rg ∾⟜⟨b,𝕨⟩⌾(a⊸⊑)↩ ⋄ @  #  -. . . . . .
      ; @                      #    . . . . .
    }¨ ⋈⌜˜nodes                #  -. . . . . .
    @                          #    . . . . .
  }¨ g                         #  -. . . . . .
  rg                           #    . . . . .
}

# edge nodes of recursive graph
re ← {⟨n2,l←n+n2×m,n+l,n2+n×m⟩}

# t_re ← (1⊑in(⊑∘⍋⊑⊣)'T') RecurToGraph d0
# •Show ⍉≍ ↕∘≠⊸(⋈¨)t_re
# •Show {re⊏t_re Dijk ⊑𝕩}˘ re
# •Show >{re⊏t_re Dijk 𝕩}¨ re

Lift ← {𝕊g:{re⊏g Dijk ⊑𝕩}˘re}˘∘(RecurToGraph⎉¯1‿∞)˜⟜(>1⊸⊑¨in)
# # Lift ← (>·{re⊏𝕨 Dijk ⊑𝕩}⌜○(<˘)⟜re RecurToGraph⎉¯1‿∞)˜⟜(>1⊸⊑¨in)
# # Lift ← ({re⊏𝕨 Dijk ⊑𝕩}⎉∞‿¯1⎉¯1‿∞⟜re RecurToGraph⎉¯1‿∞)˜⟜(>1⊸⊑¨in)
# "Ld0"Dbg Lift d0
d8 ← Lift⍟9 d0
# •Show d8
•Show ¯1+1‿2⊑(⊑in⍋'T')⊏d8
