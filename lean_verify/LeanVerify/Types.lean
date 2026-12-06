-- Grounded in rollupgate-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def rollupgate_gateUnitCostWei : Nat := 100000
def rollupgate_gateMaxCap : Nat := 10000
def rollupgate_gateDecimals : Nat := 18
inductive RollupgateGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
