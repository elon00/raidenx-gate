import LeanVerify.Correctness
namespace LeanVerify
def raidenx_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (raidenx_gateMint raidenx_gateInit 2 (2 * raidenx_gateUnitCostWei)).isSome = true := by decide
example : raidenx_gateMint { raidenx_gateInit with locked := 2 } 1 raidenx_gateUnitCostWei = none := by decide
example : raidenx_gateAcceptOwner raidenx_gateInit 0 = none := by decide
end LeanVerify
