import LeanVerify.Security
namespace LeanVerify
theorem sylvia_warbler_synthesizer_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : sylvia_warbler_synthesizerMint st amt val = some st') :
    st'.totalSupply <= sylvia_warbler_synthesizerMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold sylvia_warbler_synthesizerMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem sylvia_warbler_synthesizer_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : sylvia_warbler_synthesizerMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold sylvia_warbler_synthesizerMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
