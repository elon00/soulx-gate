import LeanVerify.Correctness
namespace LeanVerify
def soulx_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (soulx_gateMint soulx_gateInit 2 (2 * soulx_gateUnitCostWei)).isSome = true := by decide
example : soulx_gateMint { soulx_gateInit with locked := 2 } 1 soulx_gateUnitCostWei = none := by decide
example : soulx_gateAcceptOwner soulx_gateInit 0 = none := by decide
end LeanVerify
