-- Grounded in sylvia-warbler-synthesizer (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def sylvia_warbler_synthesizerUnitCostWei : Nat := 100000
def sylvia_warbler_synthesizerMaxCap : Nat := 10000
def sylvia_warbler_synthesizerDecimals : Nat := 18
inductive SylviaWarblerSynthesizerErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
