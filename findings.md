# findings.md — WEMIX Liquid Staking (stWEMIX)
Pinned: WEMIX chainId 1111 @ block 121,821,154 (2026-08-30 01:55:37 UTC). Deployment-tagged evidence (decompiled runtime + fork execution).

## In-scope logic findings (outsider takes value/control)
**NONE proven. NONE UNPROVEN.** No exit was found whose authorization, amount/backing, or guard-predicate an outsider (no permission) can defeat to take value or control.

The decisive check (diff vs. the wemix.fi-lend 2026-07-26 sibling at the guard the incident turned on — a privileged **unbacked mint**) comes back **negative**:
- stWEMIX has **no privileged mint**. The only supply-increasing path is `deposit()` (payable), which mints shares strictly against `msg.value` received. Verified on fork: owner-impersonated calls to the two owner-only supply-touching functions (`0x6a867e7f` requestMigration, `0x7ca38cb8`) reverted; totalSupply unchanged; no mint to an attacker/owner.
- The family `UPGRADE-OLD-DEPLOYMENT-LIVE-AUTHORITY` is **falsified**: the deprecated staking core `0x6f3f44b0…` holds **0 WEMIX, 0 stWEMIX, 0 governance-staking balance, and is no longer the token's minter** (token slot 252 = current core `0x6Af0…`). It meets every stated falsification criterion.

## Out-of-scope exposure (reported, not a logic finding)
- **CENTRALIZATION / key custody (dominant real risk; SAME vector as the sibling hack).** Value-at-risk ≈ **$711,000** = 3,418,255 WEMIX in core C3 × $0.2079 (re-read live @ pin), of which the stWEMIX pool backs 1,681,418 WEMIX ≈ **$349,600**. This is fully controllable by EOA keys: either ProxyAdmin owner (A3 0xfcb5Ab / A5 0xB6eD99) can upgrade C1/C3 with **no timelock**; the token owner (A1 0xaceFD6) can `executeMigration` the backing into an arbitrary new staking contract. All are EOAs with **no on-chain acquisition path** → excluded by the reachability gate (privileged party misusing non-acquirable power / key compromise). The 2026-07-26 sibling loss ($6.25M) left through exactly this door (compromised owner). **This methodology cannot clear key-custody risk; a clean on-chain result does NOT mean the system is safe.**

## Uncovered surface (named per §8 "surface you can drain cannot be deferred")
- **Core reward-accrual math under real time**: `claim`/`compound`/`updateMP` accrual could not be exercised (frozen fork does not accrue validator rewards). The reward math lives in C3 (`accWemixPerShare`, MP), NOT in the rewarder — C8 (`0x5cE05bd2…`→`0xf30b2fa2…`) resolved to a 3.1 KB config/ACL contract (`checkRewarder`/`checkOwner`/`isStaker`/`getContractAddress`), so reward-over-crediting risk is narrowed to C3's own accrual/rounding (pool-participant-scoped).
- **C6 governanceStaking `0xBEd7…`** (WEMIX native staking) holds the delegated WEMIX; its value-integrity is uncovered (system-level dependency).

## Live-value figures (re-read @ pin, sum of specific balances)
- core C3 native WEMIX: 3,418,255.616 → $710,855
- stWEMIX pooled backing: 1,681,418.071 → $349,567 ; supply 1,255,426.185 shares ; rate 1.3393 (over-backed)
- old core C9 native: 0 ; old core stWEMIX: 0
