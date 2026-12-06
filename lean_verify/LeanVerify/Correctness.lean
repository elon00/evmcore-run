import LeanVerify.Security
namespace LeanVerify
theorem evmcore_run_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : evmcore_runMint st amt val = some st') :
    st'.totalSupply <= evmcore_runMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold evmcore_runMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem evmcore_run_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : evmcore_runMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold evmcore_runMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
