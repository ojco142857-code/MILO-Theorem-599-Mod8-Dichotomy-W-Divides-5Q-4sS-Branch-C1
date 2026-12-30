import Lake
open Lake DSL

package teorema_599_dicotomia_mod8_5q_4s_c1 where
  leanOptions := #[]

require mathlib from git
  "https://github.com/leanprover-community/mathlib4.git" @ "v4.36.0"

@[default_target]
lean_lib Teorema599DicotomiaMod85Q4SC1 where
  roots := #[`Teorema599DicotomiaMod85Q4SC1]

lean_lib Teorema599DicotomiaMod85Q4SC1Verificado where
  roots := #[`Teorema599DicotomiaMod85Q4SC1Verificado]
