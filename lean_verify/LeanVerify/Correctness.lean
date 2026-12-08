import LeanVerify.Security
namespace LeanVerify
theorem qstellar_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : qstellarMint st amt val = some st') :
    st'.totalSupply <= qstellarMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold qstellarMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem qstellar_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : qstellarMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold qstellarMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
