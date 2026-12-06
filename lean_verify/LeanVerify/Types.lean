-- Grounded in raidenx-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def raidenx_gateUnitCostWei : Nat := 100000
def raidenx_gateMaxCap : Nat := 10000
def raidenx_gateDecimals : Nat := 18
inductive RaidenxGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
