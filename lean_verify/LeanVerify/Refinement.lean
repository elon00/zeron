import LeanVerify.Correctness
namespace LeanVerify
def zeronInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (zeronMint zeronInit 2 (2 * zeronUnitCostWei)).isSome = true := by decide
example : zeronMint { zeronInit with locked := 2 } 1 zeronUnitCostWei = none := by decide
example : zeronAcceptOwner zeronInit 0 = none := by decide
end LeanVerify
