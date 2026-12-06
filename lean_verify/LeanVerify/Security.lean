import LeanVerify.Invariants
namespace LeanVerify
theorem sylvia_warbler_synthesizer_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : sylvia_warbler_synthesizerMint st amt val = none := by
  simp [sylvia_warbler_synthesizerMint, hLock]

theorem sylvia_warbler_synthesizer_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * sylvia_warbler_synthesizerUnitCostWei) : sylvia_warbler_synthesizerMint st amt val = none := by
  unfold sylvia_warbler_synthesizerMint
  simp [Nat.not_le_of_lt hUnder]

theorem sylvia_warbler_synthesizer_zero_owner_rejected (st : ContractState) :
    sylvia_warbler_synthesizerAcceptOwner st 0 = none := by
  simp [sylvia_warbler_synthesizerAcceptOwner]
end LeanVerify
