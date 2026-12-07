-- Grounded in supersymmetry-partner-key (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def supersymmetry_partner_keyUnitCostWei : Nat := 100000
def supersymmetry_partner_keyMaxCap : Nat := 10000
def supersymmetry_partner_keyDecimals : Nat := 18
inductive SupersymmetryPartnerKeyErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
