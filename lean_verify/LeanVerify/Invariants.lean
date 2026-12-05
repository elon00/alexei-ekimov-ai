import LeanVerify.Transitions
namespace LeanVerify
def alexei_ekimov_aiCurvePrice (supply : Nat) : Nat :=
  alexei_ekimov_aiInitialPrice + alexei_ekimov_aiSlope * supply
end LeanVerify
