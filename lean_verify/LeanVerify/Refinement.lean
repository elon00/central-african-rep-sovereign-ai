import LeanVerify.Correctness
namespace LeanVerify
def central_african_rep_sovereign_aiInitNode : NodeGuardState := { paused := false, spent := 0, usedNonces := [] }
example : (central_african_rep_sovereign_aiExecute central_african_rep_sovereign_aiInitNode 101 5 true).isSome = true := by decide
example : central_african_rep_sovereign_aiExecute central_african_rep_sovereign_aiInitNode 101 5 false = none := by decide
example : central_african_rep_sovereign_aiExecute { central_african_rep_sovereign_aiInitNode with usedNonces := [101] } 101 5 true = none := by decide
end LeanVerify
