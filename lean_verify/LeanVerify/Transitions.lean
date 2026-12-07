import LeanVerify.State
namespace LeanVerify
def sylvia_warbler_synthesizerMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * sylvia_warbler_synthesizerUnitCostWei then none
  else if st.totalSupply + amount > sylvia_warbler_synthesizerMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def sylvia_warbler_synthesizerAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
