Dbg‿fix ← •Import "../util.bqn"
t ← [
  #    D R L U cost
  ['#',0,0,0,0, 0],
  ['.',1,1,1,1, 0],
  ['|',8,0,0,8, 2],
  ['-',0,8,8,0, 3],
  ['F',8,8,0,0, 5],
  ['7',8,0,8,0, 7],
  ['L',0,8,0,8,11],
  ['J',0,0,8,8,13],
]
id ← ⊑˘t
con ← t↓˘´1‿¯1
cost ← ⥊¯1↑˘t
Pretty ← ⊏⟜"#.│─┌┐└┘"

in ← id⊸⊐>•FLines⊑•args

# Part 1
Pad ← ⊢↑˝·≍⟜¬2+≢
m ← ⥊¬∘⊣`9⥊0
d ← {
  1≠x←1‿1⊑𝕩 ? x;
  c ← ⌽⊑⟜con¨(m/⥊𝕩)⋈¨↕4
  { 2=+´×c ? con⊐8××c;
    2=+´b←8=c ? con⊐8×b;
    1‿1⊑𝕩 } 𝕩
}˘˘∘(3‿3⊸↕)∘Pad _fix in
•Show Pretty d
•Show +´⥊d{𝕩×𝕨⊑cost}¨1++´∘(1‿1000⊸×)¨↕≢d

# Part 2
UnionFind ← {
  ⟨Get, Merge, Undo⟩ ⇐
  p ← ↕𝕩
  r ← 𝕩⥊0
  plog ← ⟨⟩
  rlog ← ⟨⟩
  SetP ← {plog ∾⟜⟨𝕨,𝕨⊑p⟩⌾(¯1⊸⊑)↩ ⋄ p 𝕩⌾(𝕨⊸⊑)↩ ⋄ @}
  SetR ← {rlog ∾⟜⟨𝕨,𝕨⊑r⟩⌾(¯1⊸⊑)↩ ⋄ r 𝕩⌾(𝕨⊸⊑)↩ ⋄ @}
  Get ← {𝕩⊑p}•_while_{𝕩≢𝕩⊑p}
  MergeImpl ← {
    𝕩≡𝕨 ? @;
    𝕩 =○(⊑⟜r) 𝕨 ? 𝕩 SetP 𝕨 ⋄ 𝕨 SetR 1+𝕨⊑r;
    𝕩 <○(⊑⟜r) 𝕨 ? 𝕩 SetP 𝕨;
    𝕨 SetP 𝕩}○Get
  Merge ← {plog∾↩e←⋈0‿2⥊⟨⟩ ⋄ rlog∾↩e ⋄ 𝕨 MergeImpl 𝕩}
  Undo ← {𝕊:
    SetP´˘⌽¯1⊑plog ⋄ plog ¯1⊸↓↩
    SetR´˘⌽¯1⊑rlog ⋄ rlog ¯1⊸↓↩ ⋄ @}
}

g ← UnionFind ⋈˜ n←≠in

drlu ← ⌽ulrd ← ⟨¯1‿0,0‿¯1,0‿1,1‿0⟩
d {
  𝕨≥2 ?
  𝕩⊸g.Merge¨ (∧´0⊸≤∧<⟜n)⊸/ (×𝕨⊏con)/drlu+4/⋈𝕩
  @ ; @
}¨ ↕n‿n
# "g"Dbg g.Get¨↕n‿n

# Part 1 but disallow self connections
d ↩ {
  𝕨≥2 ?
  𝕩⊸g.Merge¨ (∧´0⊸≤∧<⟜n)⊸/ (×𝕨⊏con)/drlu+4/⋈𝕩  # copy paste go brr
  𝕨 ; 𝕨
}¨⟜(↕n‿n)∘({
  1≠x←1‿1⊑𝕩 ? x;
  nei ← 𝕨⊸+¨ulrd
  w←𝕨
  sam ← (m/⥊𝕩) (∧´0⊸≤∧<⟜n)∘⊢◶⟨1,{(𝕨≠1)∨w ≢○g.Get 𝕩}⟩¨ nei
  c ← ⌽sam×⊑⟜con¨(m/⥊𝕩)⋈¨↕4
  { 2=+´×c ?
      con⊐8××c;
    2=+´b←8=c ?
      con⊐8×b;
    1‿1⊑𝕩 } 𝕩
}˘˘˜⟜(>↕n‿n)∘(3‿3⊸↕)∘Pad) _fix d
•Show Pretty d

# The rest is recursive backtracking, which is actually completely unnecessary
# on the actual inputs QAQ
node_ends ← (n‿n⥊⋈⟨⟩) {(∾⟜(⋈𝕨))⌾((g.Get 𝕨)⊸⊑) 𝕩}´ /○⥊⟜(↕≢)1=d

# "node_ends"Dbg node_ends
other_end ← (n‿n⥊¯1) {a‿b𝕊·: a⌾(b⊸⊑)𝕩}´ ⌽¨⊸∾ (2=≠)¨⊸(/○⥊) node_ends
# •Show ↕∘≠⊸≍other_end
end_wire_dir ← (n‿n⥊¯1) {
  d ← ⊑/8=0‿0⍉⊏⟜con˘ (∧´0⊸≤∧<⟜n)◶0‿(⊑⟜d)¨ 𝕨⊸+¨ulrd
  d⌾(𝕨⊸⊑)𝕩
}´ ⍷•Show ¯1⊸≢¨⊸(/○⥊) other_end
# "end_wire_dir"Dbg end_wire_dir

init ← ⊑/○⥊⟜(↕≢)¯1≢¨other_end
prev_dir ← 4↑/⁼⋈init⊑end_wire_dir
init g.Merge init+⊑prev_dir/ulrd
dotcnt ← +´⥊1=d
# d 3⌾(1‿2⊸⊑)↩ # debug
# d 2⌾(2‿1⊸⊑)↩ # debug
# •Show Pretty d
# dd ← ⥊d
sol_found ← 0
iter ← 0
prev_dir { pd Rec i:
  # "iter"Dbg iter+↩1
  # "pd"Dbg "ULRD"⊑˜⊑/pd
  # "i"Dbg i
  # "dotcnt"Dbg dotcnt
  # •Show '@'⌾(i⊸⊑) Pretty d
  # •Out ""
  # p ← i+⊑pd/ulrd
  dirs ← ⍉i⊸+¨∘(⊑⟜ulrd¨)⊸≍/¬pd
  wire_found ← 0
  ret ← ∨´{ # 𝕨 is the grid index, 𝕩 is the direction number
    sol_found ? 0;
    ¬(∧´0⊸≤∧<⟜n)𝕨 ? 0; # out of bounds
    8=𝕩⊑con⊏˜𝕨⊑d ? # wire
      wire_found ↩ 1
      gi ← 𝕨
      wv ← ⊑con⊐ ⌽8×pd∨4↑/⁼⋈𝕩
      d wv⌾(i⊸⊑)↩
      dotcnt -↩ 1
      next ← i⊑other_end
      dir ← 4↑/⁼⋈next⊑end_wire_dir
      ret ← {
        dotcnt=0 ? 1;
        dir Rec next
      }
      { ret=0 ?
          dotcnt +↩ 1
          d 1⌾(i⊸⊑)↩;
        sol_found↩1
      }
      ret;
    0
  }´˘dirs
  # "wire_found"Dbg wire_found
  wire_found∨ret ? ret;
pd Rec i:
  dirs ← ⍉i⊸+¨∘(⊑⟜ulrd¨)⊸≍/¬pd
  ∨´{
    sol_found ? 0;
    ¬(∧´0⊸≤∧<⟜n)𝕨 ? 0; # out of bounds
    1=𝕨⊑d ? # empty space
      gi ← 𝕨
      wv ← ⊑con⊐ ⌽8×pd∨4↑/⁼⋈𝕩
      d wv⌾(i⊸⊑)↩
      dotcnt -↩ 1
      next‿dir ← ⟨𝕨,4↑/⁼⋈3-𝕩⟩
      ret ← {
        (dotcnt=1) ∨ (next ≢○g.Get i) ?
          next g.Merge i
          dir Rec◶⟨0∘g.Undo,1⟩ next;
        0
      }
      { ret=0 ?
          dotcnt +↩ 1
          d 1⌾(i⊸⊑)↩;
        sol_found↩1
      }
      ret;
    0
  }´˘dirs
} init

•Show Pretty d
•Show +´⥊d{𝕩×𝕨⊑cost}¨1++´∘(1‿1000⊸×)¨↕≢d
