# Adversarial Audit — WEMIX Liquid Staking (stWEMIX)

**Target:** `wemix-liquid-staking` (DefiLlama) · Liquid Staking · WEMIX chain (chainId 1111)
**Pinned:** block **121,821,154** @ 2026-08-30 01:55:37 UTC · rpc `https://api.wemix.com`
**Evidence basis:** verified runtime **decompilation (heimdall v0.9.2)** + **fork execution (anvil/foundry)** at the pinned block. No public repo exists (DefiLlama `github=null`); WEMIX Scan verified-source API is policy-blocked, so decompilation of the deployed runtime stands in for source per method §3.
**Hypothesis handed off:** `UPGRADE-OLD-DEPLOYMENT-LIVE-AUTHORITY`, version-sibling of `wemix.fi-lend` (exploited 2026-07-26). Decisive check: diff at the guard the incident turned on (a privileged **unbacked mint**).

---

## 1. FINDINGS

**No in-scope finding — proven or UNPROVEN.** No path was found by which an account with no permission takes value or control it is not entitled to. See the Verdict for denominators and the Null Report for where a missed bug would most likely live.

The one real, dominant risk is **out of scope** (key-custody centralization) and is documented below and in `findings.md`; it is the exact vector the sibling protocol lost $6.25M to.

---

## 2. VERDICT — **INCOMPLETE, no exploitable path found (leaning clean on the audited surface)**

**Exit denominator.** Enumerated exits (closed set, issuance included):
- **stWEMIX token (C1) — 8 state-changing:** `deposit()` (mint), `withdrawRequest(shares)` (burn→NFT), `transfer`, `transferFrom`, `approve`/`inc`/`dec`, and owner-only `requestMigration`/`executeMigration`/`0x7ca38cb8`/`wemixWithdraw`/`setBreaker`/`setTreasury`/`feeUpdate`/`pause`/`unpause`.
- **Staking core (C3) — value-movers:** `deposit`, `withdraw(pid,tokenId,to)`, `withdrawAll`, `withdrawRequest`, `claim`, `compound`, `changeNCP`, `ncpDeposit`, `ncpWithdraw`, `updatePool`/`updateMP`/`massUpdatePools`, `0x95a12a77` (matured-withdraw executor), plus owner/role setters.

**Answered with all three questions + a citation each: every value-moving exit above.** Q1/Q2/Q3 table below. Because the per-pool **rewarder** contracts (C8) and **governanceStaking** (C6) were not audited for internal value-integrity, the denominator is **not whole** → verdict is **INCOMPLETE**, not clean, and the Null Report is mandatory.

### Q1/Q2/Q3 per exit (deployment-cited)
| Exit | Q1 Authorization/identity | Q2 Amount/backing | Q3 Check holds? |
|------|---------------------------|-------------------|-----------------|
| `deposit()` C1 | permissionless (correct — anyone may buy shares) | shares = `msg.value·supply/pooled` (getSharesByPooledWEMIX); backed by WEMIX received & forwarded to C3 | YES — donation test proved share price uses internal accounting, not `balanceOf` (immune to inflation) |
| `withdrawRequest(shares)` C1 | permissionless; burns caller's own shares (`balanceOf` check) | burns `shares`, requests unbond via C3; NFT minted for pro-rata WEMIX | YES — reduces caller balance & totalSupply atomically |
| `requestMigration`/`executeMigration`/`0x7ca38cb8`/`wemixWithdraw` C1 | **onlyOwner** (EOA) | migration moves backing to a new staking target; NOT an arbitrary mint | YES for outsiders (revert "Ownable"); owner-power = OUT-OF-SCOPE centralization |
| `withdraw(pid,tokenId,to)` C3 | requires ownership of a matured **withdrawal NFT**; pid-match | amount read from `getWithdrawalRequestInfo(tokenId)`; **NFT burned** (`0x9dc29fac`) | YES — no forge/replay/double-claim |
| `claim`/`compound(pid,to)` C3 | permissionless but position-scoped; delegates auth to `pool.rewarder` (`0x41f02c3d`); pids 37/40 stopped | rewards computed by rewarder+registry for `msg.sender`'s stake | Predicate delegated to rewarder (C8, uncovered) |
| `changeNCP(from,to,tokenId,…)` C3 | requires caller's own withdrawable **NFT** ("no withdrawable token found" otherwise) | moves own matured position between NCPs | YES — NFT-ownership gated |
| `ncpDeposit`/`ncpWithdraw` C3 | **"Only governance staking contract"** (msg.sender==C6) | validator callback | YES — outsider reverts |
| owner/role setters C3 | onlyOwner / per-pool rewarder-owner / per-pool breakerSetter | fee ≤ 10000 bp; MP basis bounded | YES — outsider reverts |

**Master conservation invariant** reconciled on live balances @ pin: stWEMIX 1,255,426.18 shares ↔ pooled 1,681,418.07 WEMIX ⇒ **1 share = 1.3393 WEMIX ≥ 1, over-backed. `issued ≤ backing` HOLDS.**

**Decisive-check result:** the sibling's bug (owner mints unbacked stablecoin) has **no analogue** here — stWEMIX has no privileged mint; only backed `deposit()` increases supply (fork-verified). Family `UPGRADE-OLD-DEPLOYMENT-LIVE-AUTHORITY` **falsified**: old core `0x6f3f44b0` holds 0 WEMIX / 0 stWEMIX / 0 gov-staking balance and is no longer the minter.

---

## 3. NULL REPORT — three places a missed bug most likely lives (ranked by cost-if-wrong)

1. **Reward/MP accrual math in the core under real time (could not be exercised on a frozen fork) — highest cost.** The honest redeem path reverted on the fork ("Deposit amount should be greater than zero") because reward compounding needs accrued rewards; a frozen fork does not accrue validator rewards. The reward MATH (per-share `accWemixPerShare`, multiplier points) lives in **C3 itself**, not in the rewarder (C8 resolved to a 3.1 KB config/ACL contract: `checkRewarder`/`checkOwner`/`isStaker`/`getContractAddress` only — it does not compute payout amounts). A precision/rounding or MP leak in `claim`/`compound`/`updateMP` would only surface with genuine accrual and is pool-participant-scoped. *Settle it:* fork that also advances `governanceStaking` reward state (or mock its `update()`), warp epochs, run `assertGe(after,before)` + per-op monotonicity over N deposit/claim/withdraw cycles and at empty/dust pool edges.
2. **governanceStaking (C6 `0xBEd7…`) value-integrity.** It custodies the delegated WEMIX; a de-peg/bad-debt/exit bug there devalues stWEMIX even though C1/C3 are correct. *Settle it:* audit C6's delegate/undelegate/withdraw exits and its reward minting as an in-scope value system.
3. **The other 33 pools' rewarder/config contracts and any degenerate empty pool.** Only pid-41's rewarder was inspected; the pattern (config/ACL) is assumed uniform. A misconfigured pool (e.g. an empty pool with an outsider-reachable first deposit and a `checkRewarder`/fee-collector left unset) could enable pool-scoped mischief. *Settle it:* inspect each pool's rewarder + breakerSetter + feeCollector for unset/dead roles.

---

## 4. OTHER — gate failures, dormant, guards, open questions

**Out-of-scope (gate: privileged non-acquirable / key compromise) — but the dominant real risk:**
- **Total EOA control, no timelock.** ProxyAdmin owners (A3/A5, EOAs) can upgrade C1/C3 arbitrarily with no delay; token owner (A1, EOA) can migrate the backing (`executeMigration`) to an attacker-chosen staking contract. VaR ≈ **$711k** (3,418,255 WEMIX × $0.2079). No on-chain path acquires these keys (no gov token, no vote, no cheap role, no deposit-to-votes). The 2026-07-26 sibling lost $6.25M through exactly this (compromised owner). **Clean on-chain ≠ safe: key custody is unaudited and is the live threat.**
- **pause()/breaker** = freeze-only (DoS, no beneficiary) → out of scope except as a theft-chain lever (none found).

**Dormant register:** none (no attacker-triggerable precondition found).
**Guard register with prices:** `ledger/guards.md` — no mispriced guard reachable by an outsider.
**Open questions (genuine external blockers):** WEMIX Scan source-verification API (`api.wemixscan.com`) is policy-blocked (proxy 502) and `scan.wemix.com` is Cloudflare-gated → verified source unobtainable; mitigated by heimdall decompilation of the deployed runtime + fork execution (deployment-tagged). No live number was blocked.

**Off-chain components the system's safety depends on:** the 5 EOA keys (A1–A5) and the WEMIX validator/governance-staking infrastructure (C6). If any EOA key is wrong-handed, the entire $711k is takeable — same as the sibling.

---
## 5. Seven-lens denominators (full dispositions in ledger/)
- **A Staleness:** token↔core share-price seam — reader `getTotalPooledWEMIX` uses internal shares; donation of 500k WEMIX did not move it (fork-proven). No atomic manipulation. KILLED (cited: fork test).
- **B Forgery:** withdrawal-NFT is the only forgeable-looking credential; `getWithdrawalRequestInfo`+pid-match+burn bind it. KILLED.
- **C Miscomputation:** share math over-backed & floor-division favors protocol on mint; reward-math edges → Null Report #2 (unexercised).
- **D Atomicity:** reentrancy guards on all mutating paths (store_x/store_o); EVM tx atomic. No discarded-return exit found.
- **E Identity:** single minter (slot 252); NCP callbacks gated to C6; pids 37/40 explicitly fenced from 41/42.
- **F Boundlessness/composition/composed-of:** donation-immune; degenerate empty pools require owner-created NCP (no outsider pool creation); composed-of deps (C6/C8) → Null Report #1/#3.
- **G Check-holds:** every guard's {meant·checked·scope-in·scope-out} matches (ledger/guards.md).
- **Fleet:** old core (C9) neutered; deprecated pids fenced; no unpatched-here sibling instance holds LS funds.
