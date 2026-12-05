import LeanVerify.Transitions
namespace LeanVerify
def ibn_al_haytham_aiCurvePrice (supply : Nat) : Nat :=
  ibn_al_haytham_aiInitialPrice + ibn_al_haytham_aiSlope * supply
end LeanVerify
