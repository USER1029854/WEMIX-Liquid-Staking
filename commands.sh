#!/bin/bash
# WEMIX Liquid Staking audit — re-runnable key commands. Pinned block 121821154, rpc https://api.wemix.com
set -e
export PATH="$HOME/.foundry/bin:$PATH"; export FOUNDRY_DISABLE_NIGHTLY_WARNING=1
RPC=https://api.wemix.com ; PIN=121821154
STWEMIX=0x9B377bd7Db130E8bD2f3641E0E161cB613DA93De
CORE=0x6Af09e1A3c886dd8560bf4Cabd65dB16Ea2724D8
OLD=0x6f3f44b0cf7c751f2a44faf6bfdd08e499eb0973

## 1. Derive deployment from DefiLlama adapter (token addr) then confirm on-chain
curl -s https://raw.githubusercontent.com/DefiLlama/DefiLlama-Adapters/main/projects/wemix-liquid-staking/index.js
cast call $STWEMIX 'totalSupply()(uint256)' --block $PIN --rpc-url $RPC              # 1,255,426e18
cast storage $STWEMIX 0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc --block $PIN --rpc-url $RPC  # impl
cast call $STWEMIX 'staking()(address)' --block $PIN --rpc-url $RPC                  # C3 (minter)

## 2. Topology + value
cast balance $CORE --block $PIN --rpc-url $RPC                                       # 3,418,255 WEMIX
cast call $STWEMIX 'getTotalPooledWEMIXWithFee()(uint256)' --block $PIN --rpc-url $RPC # 1,681,418 -> over-backed

## 3. Decompile runtime (deployment source of truth)
heimdall decompile 0xa8aadcae59f3c8ac0f4b5995b701325d687c2a8e --rpc-url $RPC --include-sol -o decomp/stwemix_impl
heimdall decompile 0x8877d727a34dcc92c8f8e8d2382832b20bcc363a --rpc-url $RPC --include-sol -t 60000 -o decomp/staking_impl_v2

## 4. Decisive check — no privileged unbacked mint (fork)
anvil --fork-url $RPC --fork-block-number $PIN --port 8545 &
FORK=http://127.0.0.1:8545
# unprivileged deposit works & is backed:
cast send $STWEMIX 'deposit()' --value 100ether --private-key 0xac0974bec39a17e36ba4a6b4d238ff944bacb478cbed5efcae784d7bf4f2ff80 --rpc-url $FORK   # -> 74.66 stWEMIX
# owner cannot mint unbacked (both revert):
cast rpc anvil_impersonateAccount 0xaceFD6c9461e0992a744EEE5AC28425aF6417089 --rpc-url $FORK
cast send $STWEMIX 'requestMigration(address,uint256)' 0x00000000000000000000000000000000DeaDBeef 1000000000000000000000000 --from 0xaceFD6c9461e0992a744EEE5AC28425aF6417089 --unlocked --rpc-url $FORK  # revert
# donation does NOT move share price (internal accounting):
cast send $CORE --value 500000ether --private-key 0xac0974bec39a17e36ba4a6b4d238ff944bacb478cbed5efcae784d7bf4f2ff80 --rpc-url $FORK
cast call $STWEMIX 'getPooledWEMIXBySharesWithFee(uint256)(uint256)' 1000000000000000000 --rpc-url $FORK  # unchanged 1.3393

## 5. Family falsification — old core inert
cast balance $OLD --block $PIN --rpc-url $RPC                                        # 0
cast call $STWEMIX 'balanceOf(address)(uint256)' $OLD --block $PIN --rpc-url $RPC    # 0

## 6. Guard probes (read-only) — all outsider calls revert with the cited guard
cast call $CORE 'ncpWithdraw(uint256,address)' 41 0x..dEaD --from 0x..dEaD --rpc-url $RPC   # "Only governance staking contract"
cast call $CORE 'withdraw(uint256,uint256,address)' 41 1e18 0x..dEaD --from 0x..dEaD --rpc-url $RPC # "Invalid token id"
cast call $CORE 'changeNCP(uint256,uint256,uint256,address,bool,bool)' 41 37 0 0x..dEaD false false --from 0x..dEaD --rpc-url $RPC # "no withdrawable token found"
