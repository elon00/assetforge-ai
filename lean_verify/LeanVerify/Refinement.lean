import LeanVerify.Correctness
namespace LeanVerify
def assetforge_aiInitNode : NodeGuardState := { paused := false, spent := 0, usedNonces := [] }
example : (assetforge_aiExecute assetforge_aiInitNode 101 5 true).isSome = true := by decide
example : assetforge_aiExecute assetforge_aiInitNode 101 5 false = none := by decide
example : assetforge_aiExecute { assetforge_aiInitNode with usedNonces := [101] } 101 5 true = none := by decide
end LeanVerify
