import LeanVerify.Correctness
namespace LeanVerify
def evangelista_torricelli_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (evangelista_torricelli_aiDisburse evangelista_torricelli_aiInitReserve 7 200).isSome = true := by decide
example : evangelista_torricelli_aiDisburse evangelista_torricelli_aiInitReserve 9 200 = none := by decide
example : evangelista_torricelli_aiDisburse evangelista_torricelli_aiInitReserve 7 600 = none := by decide
end LeanVerify
