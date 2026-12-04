import LeanVerify.Invariants
namespace LeanVerify
theorem frenx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : frenxMint st amt val = none := by
  simp [frenxMint, hLock]

theorem frenx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * frenxUnitCostWei) : frenxMint st amt val = none := by
  unfold frenxMint
  simp [Nat.not_le_of_lt hUnder]

theorem frenx_zero_owner_rejected (st : ContractState) :
    frenxAcceptOwner st 0 = none := by
  simp [frenxAcceptOwner]
end LeanVerify
