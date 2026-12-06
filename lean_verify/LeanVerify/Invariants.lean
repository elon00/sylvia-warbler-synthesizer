import LeanVerify.Transitions
namespace LeanVerify
def sylvia_warbler_synthesizerSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= sylvia_warbler_synthesizerMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
