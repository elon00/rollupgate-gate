import LeanVerify.Correctness
namespace LeanVerify
def rollupgate_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (rollupgate_gateMint rollupgate_gateInit 2 (2 * rollupgate_gateUnitCostWei)).isSome = true := by decide
example : rollupgate_gateMint { rollupgate_gateInit with locked := 2 } 1 rollupgate_gateUnitCostWei = none := by decide
example : rollupgate_gateAcceptOwner rollupgate_gateInit 0 = none := by decide
end LeanVerify
