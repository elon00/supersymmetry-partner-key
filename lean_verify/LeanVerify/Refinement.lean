import LeanVerify.Correctness
namespace LeanVerify
def supersymmetry_partner_keyInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (supersymmetry_partner_keyMint supersymmetry_partner_keyInit 2 (2 * supersymmetry_partner_keyUnitCostWei)).isSome = true := by decide
example : supersymmetry_partner_keyMint { supersymmetry_partner_keyInit with locked := 2 } 1 supersymmetry_partner_keyUnitCostWei = none := by decide
example : supersymmetry_partner_keyAcceptOwner supersymmetry_partner_keyInit 0 = none := by decide
end LeanVerify
