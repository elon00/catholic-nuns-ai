import LeanVerify.Security
namespace LeanVerify
theorem catholic_nuns_ai_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : catholic_nuns_aiMint st amt val = some st') :
    st'.totalSupply <= catholic_nuns_aiMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold catholic_nuns_aiMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem catholic_nuns_ai_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : catholic_nuns_aiMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold catholic_nuns_aiMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
