-- Grounded in hypothalamus-homeostasis (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def hypothalamus_homeostasisUnitCostWei : Nat := 100000
def hypothalamus_homeostasisMaxCap : Nat := 10000
def hypothalamus_homeostasisDecimals : Nat := 18
inductive HypothalamusHomeostasisErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
