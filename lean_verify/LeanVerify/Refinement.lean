import LeanVerify.Correctness
namespace LeanVerify
def vera_rubin_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (vera_rubin_aiDisburse vera_rubin_aiInitReserve 7 200).isSome = true := by decide
example : vera_rubin_aiDisburse vera_rubin_aiInitReserve 9 200 = none := by decide
example : vera_rubin_aiDisburse vera_rubin_aiInitReserve 7 600 = none := by decide
end LeanVerify
