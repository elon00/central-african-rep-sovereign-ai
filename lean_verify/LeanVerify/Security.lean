import LeanVerify.Invariants
namespace LeanVerify
theorem central_african_rep_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : central_african_rep_sovereign_aiExecute st n c sig = none := by
  simp [central_african_rep_sovereign_aiExecute, hP]

theorem central_african_rep_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    central_african_rep_sovereign_aiExecute st n c false = none := by
  simp [central_african_rep_sovereign_aiExecute]

theorem central_african_rep_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : central_african_rep_sovereign_aiExecute st n c sig = none := by
  unfold central_african_rep_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
