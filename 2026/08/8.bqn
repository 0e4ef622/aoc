in ← •FLines⊑•args
pw ← seed ← 6↓⊑in
st ← •ParseFloat 16↓1⊑in
le ← •ParseFloat 17↓2⊑in

# Part 1
i←1
{ 𝕩:
  pw∾↩⌽i↑(i-1)↓pw
  i+↩1
}•_while_{𝕩:(≠pw)<st+le}@
•Out le↑(st-1)↓pw

# Part 2
Get ← {
  n ← ⌊2÷˜¯1+√1+8×𝕩-≠seed
  len ← n+1
  base ← (≠seed)+2÷˜n×n+1
  n+¯1+len-𝕩-base
}•_while_{𝕩≥≠seed}
•Out seed⊏˜Get¨ 100000000000000+¯1+st+↕le
