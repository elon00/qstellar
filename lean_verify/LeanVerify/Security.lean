import LeanVerify.Invariants
namespace LeanVerify
theorem qstellar_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : qstellarMint st amt val = none := by
  simp [qstellarMint, hLock]

theorem qstellar_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * qstellarUnitCostWei) : qstellarMint st amt val = none := by
  unfold qstellarMint
  simp [Nat.not_le_of_lt hUnder]

theorem qstellar_zero_owner_rejected (st : ContractState) :
    qstellarAcceptOwner st 0 = none := by
  simp [qstellarAcceptOwner]
end LeanVerify
