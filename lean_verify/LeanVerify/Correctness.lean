import LeanVerify.Security
namespace LeanVerify
theorem hypothalamus_homeostasis_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : hypothalamus_homeostasisMint st amt val = some st') :
    st'.totalSupply <= hypothalamus_homeostasisMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold hypothalamus_homeostasisMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem hypothalamus_homeostasis_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : hypothalamus_homeostasisMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold hypothalamus_homeostasisMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
