/-
Copyright (c) 2026 Lean FRO LLC. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Author: David Thrane Christiansen
-/
import VersoSlides
import Verso.Doc.Concrete
import Tween
open VersoSlides

set_option verso.code.warnLineLength 500

#doc (Slides) "Tween Presentation" =>
%%%
theme := "black"
slideNumber := true
transition := "slide"
%%%

# Introduction

So, we know how to write inductive definitions:

```
                 plus(n, m, p)
------------- pz ----------------------- ps
plus(z, n, n)    plus(succ n, m, succ p)
```

And these correspond to inductive types in Lean...

```lean
-- !fragment
/- !hide -/
@[searchable]/- !end hide -/inductive Plus : Nat → Nat → Nat → Type
where
  | pz : Plus .zero N N
  | ps : Plus N M P →
      Plus (.succ N) M (.succ P)/- !hide -/
deriving Repr/- !end hide -/
```
