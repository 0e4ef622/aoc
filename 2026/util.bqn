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

Heap ⇐ { 𝕊:
  h ⇐ ⟨⟩
  Push ⇐ { 𝕊v:
    h ∾↩ ⋈v
    {
      h ⌽⌾(⟨⌊2÷˜𝕩-1,𝕩⟩⊸⊏)↩
      ⌊2÷˜𝕩-1
    }•_while_{
      0: 0;
      𝕩 ⍒⌾⋈○(⊑⟜h) ⌊2÷˜𝕩-1 ? 0;
      1
    } ¯1+≠h
    @
  }
  Pop ⇐ { 𝕊:
    1=≠h ? r←⊑h ⋄ h↩⟨⟩ ⋄ r;
    r ← ⊑h
    h (¯1⊑h)⌾⊑↩
    h ¯1⊸↓↩
    {
      ch ← 1+2×𝕩
      ch<≠h ?
      ch2 ← 2+2×𝕩
      {ch2<≠h ? ch¬∘⍋⌾⋈○(⊑⟜h)ch2 ? ch↩ch2; @}
      ch¬∘⍒⌾⋈○(⊑⟜h)𝕩 ?
      h ⌽⌾(𝕩‿ch⊸⊏)↩
      ch;
      @
    }•_while_(≠⟜@) 0
    r
  }
}

# { test:
#   a←•rand.Deal 10
#   h←Heap@
#   h.Push¨a
#   •Show h.h
#   {•Show 𝕩.Pop@⋄𝕩}•_while_{×≠𝕩.h} h
# }
