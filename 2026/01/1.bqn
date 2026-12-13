ParseInt ← (10⊸×⊸+˜´∘⌽-⟜'0')
input ← ParseInt¨•FLines 0 ⊑ •args
sin ← ∧input
c ← ⊒sin
s ← 1⌽0=c

occ ← s/c
dedup ← s/sin
g ← ⍒occ
•Out "Part 1: "∾•Fmt ×´3↑g⊏dedup
•Out "Part 2: "∾•Fmt ×´¯3↑g⊏dedup
