import LeanVerify.Invariants
namespace LeanVerify
theorem agrochain_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : agrochain_aiExecute st n c sig = none := by
  simp [agrochain_aiExecute, hP]

theorem agrochain_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    agrochain_aiExecute st n c false = none := by
  simp [agrochain_aiExecute]

theorem agrochain_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : agrochain_aiExecute st n c sig = none := by
  unfold agrochain_aiExecute
  rw [hSeen]
  simp
end LeanVerify
