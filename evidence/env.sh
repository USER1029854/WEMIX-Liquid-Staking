export PATH="$HOME/.foundry/bin:$PATH"
export FOUNDRY_DISABLE_NIGHTLY_WARNING=1
export RPC=https://api.wemix.com
export PIN=121821154
export STWEMIX=0x9B377bd7Db130E8bD2f3641E0E161cB613DA93De
export STWEMIX_IMPL=0xa8aadcae59f3c8ac0f4b5995b701325d687c2a8e
export STWEMIX_ADMIN=0xb99c720d3ab8c04ba52489781f4a8326e4a88158
c(){ cast "$@" --rpc-url $RPC; }
export -f c 2>/dev/null || true
