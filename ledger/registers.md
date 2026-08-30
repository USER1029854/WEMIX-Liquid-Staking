# WEMIX Liquid Staking — Audit Ledger (nine registers)
Pinned: WEMIX (chainId 1111) @ block **121,821,154**, ts 1788054937 (2026-08-30 01:55:37 UTC), rpc https://api.wemix.com
Deployment source = verified/decompiled runtime at pinned block (heimdall v0.9.2). Repo NOT used (no public repo; DefiLlama github=null).
WEMIX price basis: DefiLlama $260,994.62 / 1,255,426.18 WEMIX = **$0.2079/WEMIX** (read 2026-08-27).

## 1. Inventory (row count == on-disk artifact count)
| ID | Component | Addr | Role | Value/authority | Proxy→impl | Artifact |
|----|-----------|------|------|-----------------|-----------|----------|
| C1 | stWEMIX token (StWEMIXV2 v3) | 0x9B377bd7Db130E8bD2f3641E0E161cB613DA93De | ERC20 share token; only minter of stWEMIX | issues claim on value (shares) | 1967→0xa8aa…2a8e | bytecode/, decomp/stwemix_impl |
| C2 | stWEMIX ProxyAdmin (OZ) | 0xb99c720d3ab8c04ba52489781f4a8326e4a88158 | upgrade authority for C1 | authority | — | bytecode/ |
| C3 | Staking core ("Wonder") | 0x6Af09e1A3c886dd8560bf4Cabd65dB16Ea2724D8 | holds 3,418,255 WEMIX; 34 pools; NCP delegation | holds value | 1967→0x8877…363a | bytecode/, decomp/staking_impl(_v2) |
| C4 | Staking core ProxyAdmin | 0x2965fef46990d369d90ac7f3a678778aed84f90b | upgrade authority for C3 | authority | — | bytecode/ |
| C5 | Withdrawal NFT (NCP-Staking, 2640 supply) | 0x1C1eD327bC7Ce9a7eEF9eCB120576055e43b30d8 | ERC721 unbonding receipts | authority over redemptions | proxy | live reads |
| C6 | governanceStaking (WEMIX native staking) | 0xBEd789c6008F788a28fc222C83082D67033Daf7F | validator/NCP delegation sink; holds delegated WEMIX | holds value (EXTERNAL/uncovered) | contract | live reads |
| C7 | registry | 0x2e051A657014024f3e6099fBF3931F8Dc14Ef0F8 | NCP registry consulted by claim/compound | authority (EXTERNAL) | contract | live reads |
| C8 | pid-41 rewarder | 0x5cE05bd203794ECB94472F49a3A68A1D826617c2 | reward accounting + auth for claim/compound/fees on LS pool | authority (EXTERNAL/uncovered) | 1967→0xf30b2fa2… | live reads |
| C9 | OLD staking core (deprecated) | 0x6f3f44b0cf7c751f2a44faf6bfdd08e499eb0973 | token's minter until ~block 21.1M; now INERT | **0 WEMIX, 0 stWEMIX, not minter** | proxy | live reads |
| A1 | stWEMIX owner (EOA) | 0xaceFD6c9461e0992a744EEE5AC28425aF6417089 | token admin/migration | key-custody | EOA | live reads |
| A2 | stWEMIX breaker (EOA) | 0xFD35d296C2bEe14c4A2De0dc5Fe8dbd8429735c8 | pause C1 | key-custody | EOA | live reads |
| A3 | C2 ProxyAdmin owner (EOA) | 0xfcb5Aba0425a812cD8959e925c86101254f0F5c8 | upgrade C1 | key-custody | EOA | live reads |
| A4 | core owner (EOA) | 0xfB86f77B84AAE47dA6497a8623d62E9d47117608 | core admin | key-custody | EOA | live reads |
| A5 | C4 ProxyAdmin owner (EOA) | 0xB6eD997c34B3ca98040180FAA3FEcEe32d4351aa | upgrade C3 | key-custody | EOA | live reads |

## 2. Exits (issuance included) — see report §Exits for full Q1/Q2/Q3
Token C1: deposit()[backed mint], withdrawRequest(shares)[burn→NFT], requestMigration/executeMigration/7ca38cb8/wemixWithdraw[owner], transfer/approve.
Core C3: deposit, withdraw(pid,tokenId,to)[NFT], withdrawAll, withdrawRequest, claim, compound, changeNCP[NFT], ncpDeposit/ncpWithdraw[gov-only], updatePool/updateMP/massUpdatePools, + owner/role setters.

## 6. Invariants (checked @ pin)
- CONSERVATION: stWEMIX 1,255,426.18 shares ↔ getTotalPooledWEMIX 1,681,418.07 WEMIX ⇒ 1 share = 1.3393 WEMIX ≥ 1. **Over-backed. HOLDS.**
- SINGLE MINTER: token slot252(staking)=C3 only; only deposit() increases supply (backed by msg.value). HOLDS.
- DONATION-RESISTANT: direct 500,000 WEMIX transfer to C3 left getTotalPooledWEMIX and share price unchanged (internal share accounting). HOLDS.
- NFT redemption: withdraw() reads getWithdrawalRequestInfo(tokenId), checks pid-match, burns NFT (burn 0x9dc29fac). No double-claim. HOLDS.

## 8. Anomalies (resolved)
- ANOM-1: core native 3.42M WEMIX > stWEMIX-implied backing 1.68M → RESOLVED: core is multi-pool (34 pools) aggregator; LS is pid 41 only; real value-at-risk in core ≈ $711K > $254K adapter figure.
- ANOM-2: pids 37/40 "stopped", 41/42 replacements sharing same NCPs → RESOLVED: old/new pool pattern inside core; stopped pids explicitly gated in withdraw/claim/compound/95a12a77.
- ANOM-3: heimdall decompiled changeNCP/addPool as trivial `pure` → RESOLVED: decompiler symbolic-exec timeout; ground-truth via fork probing (changeNCP is NFT-ownership gated).

## 9. Open questions (genuine external blockers)
- WEMIX Scan verified-source API (api.wemixscan.com) is policy-blocked (proxy 502); scan.wemix.com is Cloudflare-gated. Mitigated: used heimdall decompilation of runtime + fork execution as source of truth (deployment-tagged).
