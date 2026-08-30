# Register 5 — Guards, priced in dollars from live state @ pin (block 121,821,154)

| GUARD | Protects | Defeat/acquire cost (USD) | Who changes it / how fast | Lens-G {meant · checked · scope-in · scope-out} |
|-------|----------|---------------------------|---------------------------|-----------------------------------------------|
| G1 onlyOwner (token C1, EOA 0xaceFD6) | requestMigration/executeMigration/wemixWithdraw/setBreaker/setTreasury/feeUpdate | **Not acquirable on-chain** — no gov token, no vote, no cheap role; only EOA-key compromise (OUT OF SCOPE). | owner via transferOwnership; instant | meant=only project admin · checks msg.sender==owner · in=owner · out=owner. MATCH |
| G2 onlyOwner (core C3, EOA 0xfB86f7) | removePool/setRegistry/setWithdrawalNFT/setUnbondTime/setPlatform&MP params | Not acquirable on-chain (EOA key only). | owner; instant | MATCH |
| G3 ProxyAdmin.owner (C2 EOA 0xfcb5Ab; C4 EOA 0xB6eD99) | arbitrary upgrade of C1/C3 ⇒ total control of $711K+ | Not acquirable on-chain (EOA key only). | ProxyAdmin owner; instant, NO timelock | MATCH (bare Ownable, no delay) |
| G4 onlyBreaker (token EOA 0xFD35d2; per-pool breakerSetter) | pause() — freeze only (DoS, no beneficiary) | Not acquirable on-chain. | breaker/breakerSetter; instant | MATCH |
| G5 "Only governance staking contract" (C6 0xBEd7) | ncpDeposit/ncpWithdraw (move WEMIX to/from validator) | Not acquirable — caller must be C6, a system contract. | fixed by registry/config | meant=only gov-staking callback · checks msg.sender==govStaking · MATCH |
| G6 per-pool rewarder-owner (pool.rewarder.isRewarderOwner) | setRewardFeeRatio(Request)/setFeeCollector | Not acquirable unless attacker owns the pool's rewarder. | rewarder owner | MATCH (delegated to external rewarder C8) |
| G7 Withdrawal-NFT ownership + pid-match + burn | withdraw / changeNCP / 95a12a77 payout | Requires owning a matured NFT (i.e., own deposit); cannot forge/replay (NFT burned). | — | meant=pay only NFT owner their unbonded amount · checks ownerOf+pid+burn · MATCH |
| G8 Reentrancy guard (store_x / store_o) | withdraw/claim/compound/deposit/withdrawRequest | n/a (guard present on mutating paths) | — | MATCH |
| G9 Internal share accounting (not balanceOf) | share price integrity | Donation of 500,000 WEMIX did NOT move share price (proven on fork). | — | MATCH |

**Conclusion:** every guard on a fund-moving path is either position/NFT-scoped (G7), callback-scoped (G5), or held by an EOA with NO on-chain acquisition path (G1–G4). There is no cheap-to-acquire role, no governance float to buy, no deposit-to-votes route, and no timelock to bypass. Guard pricing yields **no mispriced guard reachable by an outsider.**
