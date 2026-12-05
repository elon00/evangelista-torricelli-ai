import LeanVerify.Transitions
namespace LeanVerify
def evangelista_torricelli_aiCurvePrice (supply : Nat) : Nat :=
  evangelista_torricelli_aiInitialPrice + evangelista_torricelli_aiSlope * supply
end LeanVerify
