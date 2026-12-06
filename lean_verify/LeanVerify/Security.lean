import LeanVerify.Invariants
namespace LeanVerify
theorem grenada_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : grenada_sovereign_aiExecute st n c sig = none := by
  simp [grenada_sovereign_aiExecute, hP]

theorem grenada_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    grenada_sovereign_aiExecute st n c false = none := by
  simp [grenada_sovereign_aiExecute]

theorem grenada_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : grenada_sovereign_aiExecute st n c sig = none := by
  unfold grenada_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
