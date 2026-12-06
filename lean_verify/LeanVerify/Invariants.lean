import LeanVerify.Transitions
namespace LeanVerify
def vera_rubin_aiCurvePrice (supply : Nat) : Nat :=
  vera_rubin_aiInitialPrice + vera_rubin_aiSlope * supply
end LeanVerify
