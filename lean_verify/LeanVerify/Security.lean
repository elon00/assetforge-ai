import LeanVerify.Invariants
namespace LeanVerify
theorem assetforge_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : assetforge_aiExecute st n c sig = none := by
  simp [assetforge_aiExecute, hP]

theorem assetforge_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    assetforge_aiExecute st n c false = none := by
  simp [assetforge_aiExecute]

theorem assetforge_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : assetforge_aiExecute st n c sig = none := by
  unfold assetforge_aiExecute
  rw [hSeen]
  simp
end LeanVerify
