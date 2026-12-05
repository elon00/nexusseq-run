import LeanVerify.Security
namespace LeanVerify
theorem nexusseq_run_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : nexusseq_runMint st amt val = some st') :
    st'.totalSupply <= nexusseq_runMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold nexusseq_runMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem nexusseq_run_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : nexusseq_runMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold nexusseq_runMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
