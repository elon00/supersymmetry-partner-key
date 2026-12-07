import LeanVerify.Transitions
namespace LeanVerify
def supersymmetry_partner_keySupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= supersymmetry_partner_keyMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
