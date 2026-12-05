import LeanVerify.Correctness
namespace LeanVerify
def catholic_nuns_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (catholic_nuns_aiMint catholic_nuns_aiInit 2 (2 * catholic_nuns_aiUnitCostWei)).isSome = true := by decide
example : catholic_nuns_aiMint { catholic_nuns_aiInit with locked := 2 } 1 catholic_nuns_aiUnitCostWei = none := by decide
example : catholic_nuns_aiAcceptOwner catholic_nuns_aiInit 0 = none := by decide
end LeanVerify
