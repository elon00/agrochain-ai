import LeanVerify.Correctness
namespace LeanVerify
def agrochain_aiInitNode : NodeGuardState := { paused := false, spent := 0, usedNonces := [] }
example : (agrochain_aiExecute agrochain_aiInitNode 101 5 true).isSome = true := by decide
example : agrochain_aiExecute agrochain_aiInitNode 101 5 false = none := by decide
example : agrochain_aiExecute { agrochain_aiInitNode with usedNonces := [101] } 101 5 true = none := by decide
end LeanVerify
