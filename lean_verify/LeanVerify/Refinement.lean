import LeanVerify.Correctness
namespace LeanVerify
def qmoosa_exchangeInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (qmoosa_exchangeMint qmoosa_exchangeInit 2 (2 * qmoosa_exchangeUnitCostWei)).isSome = true := by decide
example : qmoosa_exchangeMint { qmoosa_exchangeInit with locked := 2 } 1 qmoosa_exchangeUnitCostWei = none := by decide
example : qmoosa_exchangeAcceptOwner qmoosa_exchangeInit 0 = none := by decide
end LeanVerify
