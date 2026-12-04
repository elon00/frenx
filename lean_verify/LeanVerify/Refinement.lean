import LeanVerify.Correctness
namespace LeanVerify
def frenxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (frenxMint frenxInit 2 (2 * frenxUnitCostWei)).isSome = true := by decide
example : frenxMint { frenxInit with locked := 2 } 1 frenxUnitCostWei = none := by decide
example : frenxAcceptOwner frenxInit 0 = none := by decide
end LeanVerify
