import LeanVerify.Invariants
namespace LeanVerify
theorem supersymmetry_partner_key_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : supersymmetry_partner_keyMint st amt val = none := by
  simp [supersymmetry_partner_keyMint, hLock]

theorem supersymmetry_partner_key_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * supersymmetry_partner_keyUnitCostWei) : supersymmetry_partner_keyMint st amt val = none := by
  unfold supersymmetry_partner_keyMint
  simp [Nat.not_le_of_lt hUnder]

theorem supersymmetry_partner_key_zero_owner_rejected (st : ContractState) :
    supersymmetry_partner_keyAcceptOwner st 0 = none := by
  simp [supersymmetry_partner_keyAcceptOwner]
end LeanVerify
