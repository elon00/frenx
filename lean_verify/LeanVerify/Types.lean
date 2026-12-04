-- Grounded in frenx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def frenxUnitCostWei : Nat := 1
def frenxMaxCap : Nat := 10000
def frenxDecimals : Nat := 9
inductive FrenxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
