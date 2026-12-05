import LeanVerify.Correctness
namespace LeanVerify
def ibn_al_haytham_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (ibn_al_haytham_aiDisburse ibn_al_haytham_aiInitReserve 7 200).isSome = true := by decide
example : ibn_al_haytham_aiDisburse ibn_al_haytham_aiInitReserve 9 200 = none := by decide
example : ibn_al_haytham_aiDisburse ibn_al_haytham_aiInitReserve 7 600 = none := by decide
end LeanVerify
