import LeanVerify.Invariants
namespace LeanVerify
theorem qmoosa_exchange_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : qmoosa_exchangeMint st amt val = none := by
  simp [qmoosa_exchangeMint, hLock]

theorem qmoosa_exchange_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * qmoosa_exchangeUnitCostWei) : qmoosa_exchangeMint st amt val = none := by
  unfold qmoosa_exchangeMint
  simp [Nat.not_le_of_lt hUnder]

theorem qmoosa_exchange_zero_owner_rejected (st : ContractState) :
    qmoosa_exchangeAcceptOwner st 0 = none := by
  simp [qmoosa_exchangeAcceptOwner]
end LeanVerify
