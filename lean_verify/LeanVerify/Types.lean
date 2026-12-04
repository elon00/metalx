-- Grounded in metalx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def metalxUnitCostWei : Nat := 1
def metalxMaxCap : Nat := 10000
def metalxDecimals : Nat := 9
inductive MetalxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
