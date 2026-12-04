import LeanVerify.Correctness
namespace LeanVerify
def cryptaInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (cryptaMint cryptaInit 2 (2 * cryptaUnitCostWei)).isSome = true := by decide
example : cryptaMint { cryptaInit with locked := 2 } 1 cryptaUnitCostWei = none := by decide
example : cryptaAcceptOwner cryptaInit 0 = none := by decide
end LeanVerify
