⟨Dbg⟩ ← •Import "../util.bqn"
in ← •FLines⊑•args
in ↩ >¨((⊢-˜+`×¬)∘(⟨⟩⊸≡¨)⊔⊢) in
# •Show in

# ULRD
GridToGraph ← { 𝕊m:
  h‿w ← ≢m
  m ∊↩ ".@S"
  (↕h×w) { 𝕨⊑⥊m ?
    >⋈⟜1¨𝕩/𝕨+⟨-w,¯1,1,w⟩;
    ↕0‿2
  }¨ ⥊<˘˘⍉>⟨»m,»˘m,«˘m,«m⟩
}

# s is a list of initial positions
Bfs ← { g𝕊s:
  dist ← 0¨⌾(s⊸⊏)∞¨g
  (∾{ 𝕊i:
    q ← ⟨⟩
    e ← i⊑g
    { ch‿d:
      nd ← d+i⊑dist
      nd<ch⊑dist ?
        dist nd⌾(ch⊸⊑)↩
        q ∾↩ ch
      @; @
    }˘e
    q
  }¨)•_while_(×≠) s
  dist
}

dists ← {GridToGraph Bfs ·/·⥊=⟜'S'}¨in

# Part 1
•Show ×´dists{+´𝕨/˜⥊𝕩='@'}¨in

# Part 2
# •Show in
r ← dists { d𝕊m:
  # "dists"Dbg m≢⊸⥊d
  om ← m
  h‿w ← ≢m
  init ← /'@'=⥊m
  dest ← /'S'=⥊m
  vis ← ⟨init⟩ •Hashmap ↕1
  m ↩ m∊".@S"
  ne ← ⥊<˘˘⍉>⟨»m,»˘m,«˘m,«m⟩
  m ⥊↩
  Heur ← ⌈´⊏⟜d
  F ← vis.Get+Heur
  # A*
  { 𝕊q:
    # "≠q"Dbg ≠q
    # "metric"Dbg F ⊑q
    # "state"Dbg '@'¨⌾((⊑q)⊸⊏⥊) om+('.'-'@')×'@'=om
    dest≡⊑q ? @;

    𝕊q:
    i ← ⊑q
    q ↩ 1↓q
    e ← ⟨-w,¯1,1,w⟩+⌜i
    valid ← e⊏m
    e ↩ (i⊸×˘¬valid)+(e×valid)
    { px ← vis.Has◶{q∾↩⋈𝕩 ⋄ ∞}‿vis.Get 𝕩
      𝕩 vis.Set px⌊1+vis.Get i }˘e
    (⍋F¨)⊸⊏q
  }•_while_= ⟨init⟩
  vis.Get dest
}¨in
•Show ×´r
