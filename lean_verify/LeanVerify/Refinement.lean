import LeanVerify.Correctness
namespace LeanVerify
def qstellarInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (qstellarMint qstellarInit 2 (2 * qstellarUnitCostWei)).isSome = true := by decide
example : qstellarMint { qstellarInit with locked := 2 } 1 qstellarUnitCostWei = none := by decide
example : qstellarAcceptOwner qstellarInit 0 = none := by decide
end LeanVerify
