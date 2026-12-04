import LeanVerify.Invariants
namespace LeanVerify
theorem btux_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : btuxMint st amt val = none := by
  simp [btuxMint, hLock]

theorem btux_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * btuxUnitCostWei) : btuxMint st amt val = none := by
  unfold btuxMint
  simp [Nat.not_le_of_lt hUnder]

theorem btux_zero_owner_rejected (st : ContractState) :
    btuxAcceptOwner st 0 = none := by
  simp [btuxAcceptOwner]
end LeanVerify
