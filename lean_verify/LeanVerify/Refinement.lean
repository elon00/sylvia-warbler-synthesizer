import LeanVerify.Correctness
namespace LeanVerify
def sylvia_warbler_synthesizerInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (sylvia_warbler_synthesizerMint sylvia_warbler_synthesizerInit 2 (2 * sylvia_warbler_synthesizerUnitCostWei)).isSome = true := by decide
example : sylvia_warbler_synthesizerMint { sylvia_warbler_synthesizerInit with locked := 2 } 1 sylvia_warbler_synthesizerUnitCostWei = none := by decide
example : sylvia_warbler_synthesizerAcceptOwner sylvia_warbler_synthesizerInit 0 = none := by decide
end LeanVerify
