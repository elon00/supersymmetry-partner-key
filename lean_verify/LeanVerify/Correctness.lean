import LeanVerify.Security
namespace LeanVerify
theorem supersymmetry_partner_key_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : supersymmetry_partner_keyMint st amt val = some st') :
    st'.totalSupply <= supersymmetry_partner_keyMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold supersymmetry_partner_keyMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem supersymmetry_partner_key_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : supersymmetry_partner_keyMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold supersymmetry_partner_keyMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
