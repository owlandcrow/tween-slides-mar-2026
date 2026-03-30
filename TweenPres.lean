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
                    plus(N, M, P)
---------------- pz ----------------------- ps
plus(zero, N, N)    plus(succ N, M, succ P)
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

# Big-Step Semantics

Inductive definitions for PL semantics:

```
                   E1 ⇓ num N
                   E2 ⇓ num M
                   plus(N, M, P)
------------- eNum ----------------------- eAdd
num N ⇓ num N      add E1 E2 ⇓ num P
```

```lean
-- !fragment
/- !hide -/
inductive Tm : Type where
  | num : Nat → Tm
  | add : Tm → Tm → Tm

@[searchable]/- !end hide -/inductive Eval : Tm → Tm → Type
where
  | eNum : Eval (.num N) (.num N)
  | ps : Eval E1 (.num N) →
      Eval E2 (.num M) →
      Plus N M P →
      Eval (.add E1 E2) (.num P)/- !hide -/
deriving Repr/- !end hide -/
```
