// SPDX-License-Identifier: MIT
pragma solidity >=0.8.0;

/// @title            Decompiled Contract
/// @author           Jonathan Becker <jonathan@jbecker.dev>
/// @custom:version   heimdall-rs v0.9.2
///
/// @notice           This contract was decompiled using the heimdall-rs decompiler.
///                     It was generated directly by tracing the EVM opcodes from this contract.
///                     As a result, it may not compile or even be valid solidity code.
///                     Despite this, it should be obvious what each function does. Overall
///                     logic should have been preserved throughout decompiling.
///
/// @custom:github    You can find the open-source decompiler here:
///                       https://heimdall.rs

contract DecompiledContract {
    uint256 public constant decimals = 18;
    uint256 public constant version = 3;
    
    uint256 public unresolved_f70e45ec;
    address public staking;
    bytes32 store_o;
    address public breaker;
    bytes32 store_p;
    bytes32 store_j;
    uint256 public pid;
    address public owner;
    address public pendingStaking;
    address public treasury;
    uint256 public totalSupply;
    uint256 public getTotalPooledWEMIXWithFee;
    uint256 public unresolved_5d788718;
    bool public paused;
    bytes32 store_q;
    uint256 public unresolved_b977d575;
    mapping(bytes32 => bytes32) storage_map_k;
    uint256 public pendingTokenId;
    
    event Event_211a2223();
    event Initialized(uint8);
    event SetBreaker(address);
    event Paused(address);
    event Transfer(address, address, uint256);
    event SetTreasury(address);
    event SetFee(uint256, uint256);
    event Approval(address, address, uint256);
    event Unpaused(address);
    event OwnershipTransferred(address, address);
    
    /// @custom:selector    0x6a867e7f
    /// @custom:signature   Unresolved_6a867e7f(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_6a867e7f(address arg0, uint256 arg1) public {
        require(arg0 == (address(arg0)));
        require(msg.sender == (address(owner)), "Ownable: caller is not the owner");
        require(address(arg0), "Migration request exists");
        pendingStaking = (address(arg0)) | (uint96(pendingStaking));
        unresolved_f70e45ec = arg1;
        require(!pendingTokenId, "Migration request exists");
        var_b = pid;
        require(address(staking).code.length);
        (bool success, bytes memory ret0) = address(staking).Unresolved_1069f3b5(var_b); // staticcall
        uint256 var_e = var_e + (uint248(ret0.length + 0x1f));
        require(!((var_e + ret0.length) - var_e) < 0xa0);
        require(!((var_e + ret0.length) - var_e) < 0xa0);
        require(!((var_e + 0xa0) > 0xffffffffffffffff) | ((var_e + 0xa0) < var_e));
        var_e = var_e + 0xa0;
        var_r = pid;
        require(address(staking).code.length);
        (bool success, bytes memory ret0) = address(staking).{ value: 0 ether }Unresolved_ddd5e1b2(var_r); // call
        require(!(address(this).balance < address(this).balance), "ERC20: mint to the zero address");
        require(!((address(this).balance - address(this).balance) & (getTotalPooledWEMIXWithFee > (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff / (address(this).balance - address(this).balance)))), "ERC20: mint to the zero address");
        require(0x2710, "ERC20: mint to the zero address");
        require(!(var_e.length > (~(address(this).balance - address(this).balance))), "ERC20: mint to the zero address");
        require(!((var_e.length + (address(this).balance - address(this).balance)) < ((address(this).balance - address(this).balance * getTotalPooledWEMIXWithFee) / 0x2710)), "ERC20: mint to the zero address");
        require((var_e.length + (address(this).balance - address(this).balance)) - ((address(this).balance - address(this).balance * getTotalPooledWEMIXWithFee) / 0x2710), "ERC20: mint to the zero address");
        require(address(treasury), "ERC20: mint to the zero address");
        require(!(totalSupply > (~((address(this).balance - address(this).balance * getTotalPooledWEMIXWithFee) / 0x2710))), "ERC20: mint to the zero address");
        require(!(((address(this).balance - address(this).balance * getTotalPooledWEMIXWithFee) / 0x2710) & (totalSupply > (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff / ((address(this).balance - address(this).balance * getTotalPooledWEMIXWithFee) / 0x2710)))), "ERC20: mint to the zero address");
        require((var_e.length + (address(this).balance - address(this).balance)) - ((address(this).balance - address(this).balance * getTotalPooledWEMIXWithFee) / 0x2710), "ERC20: mint to the zero address");
        require(address(treasury), "ERC20: mint to the zero address");
    }
    
    /// @custom:selector    0x06fdde03
    /// @custom:signature   name() public view returns (string memory)
    function name() public view returns (string memory) {
        if (store_j) {
            if (!(store_j) == ((store_j >> 0x01) < 0x20)) {
                uint256 var_c = var_c + (0x20 + (((0x1f + (store_j >> 0x01)) / 0x20) * 0x20));
                if (store_j) {
                    if (!(store_j) == ((store_j >> 0x01) < 0x20)) {
                        if (!store_j >> 0x01) {
                            if (0x1f < (store_j >> 0x01)) {
                                var_a = 0x36;
                                if ((0x20 + var_c) + (store_j >> 0x01) > (0x20 + (0x20 + var_c))) {
                                    if (!0 > var_c.length) {
                                        return abi.encodePacked(0x20, var_c.length);
                                        return abi.encodePacked(0x20, var_c.length);
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x39509351
    /// @custom:signature   increaseAllowance(address arg0, uint256 arg1) public returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function increaseAllowance(address arg0, uint256 arg1) public returns (bool) {
        require(arg0 == (address(arg0)));
        var_a = address(arg0);
        require(!(storage_map_k[var_a] > ~(arg1)), "ERC20: approve to the zero address");
        require(address(msg.sender), "ERC20: approve to the zero address");
        require(address(arg0), "ERC20: approve to the zero address");
        var_a = address(arg0);
        storage_map_k[var_a] = storage_map_k[var_a] + arg1;
        emit Approval(address(msg.sender), address(arg0), storage_map_k[var_a] + arg1);
        return 0x01;
    }
    
    /// @custom:selector    0xa457c2d7
    /// @custom:signature   decreaseAllowance(address arg0, uint256 arg1) public returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function decreaseAllowance(address arg0, uint256 arg1) public returns (bool) {
        require(arg0 == (address(arg0)));
        var_a = address(arg0);
        require(!(storage_map_k[var_a] < arg1), "ERC20: decreased allowance below zero");
        require(address(msg.sender), "ERC20: approve to the zero address");
        require(address(arg0), "ERC20: approve to the zero address");
        var_a = address(arg0);
        storage_map_k[var_a] = storage_map_k[var_a] - arg1;
        emit Approval(address(msg.sender), address(arg0), storage_map_k[var_a] - arg1);
        return 0x01;
    }
    
    /// @custom:selector    0xe3211047
    /// @custom:signature   Unresolved_e3211047() public
    function Unresolved_e3211047() public {
        require(msg.sender == (address(owner)), "Ownable: caller is not the owner");
        require(!unresolved_5d788718, "StWEMIXV2::wemixWithdraw: cannot withdraw in migration period.");
        (bool success, bytes memory ret0) = address(msg.sender).transfer(address(this).balance);
        require(ret0.length == 0, "StWEMIXV2::wemixWithdraw.");
    }
    
    /// @custom:selector    0xe4c57bd7
    /// @custom:signature   setBreaker(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setBreaker(address arg0) public {
        require(arg0 == (address(arg0)));
        require(msg.sender == (address(owner)), "Ownable: caller is not the owner");
        require(!(!address(arg0)), "StWEMIX::initialize: INVALID_ADDRESS.");
        require(!(!address(arg0)), "StWEMIX::initialize: INVALID_ADDRESS.");
        breaker = (0x0100 * (address(arg0))) | (uint96(breaker));
        emit SetBreaker(address((0x0100 * (arg0)) | (uint96(breaker)) / 0x0100));
    }
    
    /// @custom:selector    0x23b872dd
    /// @custom:signature   Unresolved_23b872dd(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_23b872dd(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0x1d62ebd9
    /// @custom:signature   rewardOf(address arg0) public returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function rewardOf(address arg0) public returns (uint256) {
        require(arg0 == (address(arg0)));
        var_b = pid;
        require(address(staking).code.length);
        (bool success, bytes memory ret0) = address(staking).Unresolved_98969e82(var_b); // staticcall
        uint256 var_d = var_d + (uint248(ret0.length + 0x1f));
        require(!((var_d + ret0.length) - var_d) < 0x20);
        require(!bytes1(breaker));
        require(!0x2710 < getTotalPooledWEMIXWithFee);
        require(!(var_d.length) & ((0x2710 - getTotalPooledWEMIXWithFee) > (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff / var_d.length)));
        require(0x2710);
        require(totalSupply);
        return 0;
    }
    
    /// @custom:selector    0xda6aeb42
    /// @custom:signature   Unresolved_da6aeb42() public
    function Unresolved_da6aeb42() public {
        require(msg.sender == (address(owner)), "Ownable: caller is not the owner");
        var_b = pid;
        require(address(staking).code.length);
        (bool success, bytes memory ret0) = address(staking).{ value: 0 ether }Unresolved_0ad58d2f(var_b); // call
        staking = (address(pendingStaking)) | (uint96(staking));
        pid = unresolved_f70e45ec;
        emit Event_211a2223(address(staking), pid, address(pendingStaking), unresolved_f70e45ec);
        var_b = pid;
        var_c = unresolved_5d788718;
        var_d = address(this);
        uint256 var_h = 0;
        require(address(staking).code.length);
        (bool success, bytes memory ret0) = address(staking).{ value: unresolved_5d788718 }Unresolved_6366ebe3(var_b, var_c, var_d, var_h); // call
        pendingTokenId = 0;
        unresolved_5d788718 = 0;
    }
    
    /// @custom:selector    0x827962f9
    /// @custom:signature   Unresolved_827962f9(uint256 arg0) public returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_827962f9(uint256 arg0) public returns (uint256) {
        var_b = pid;
        require(address(staking).code.length);
        (bool success, bytes memory ret0) = address(staking).Unresolved_98969e82(var_b); // staticcall
        uint256 var_d = var_d + (uint248(ret0.length + 0x1f));
        require(!((var_d + ret0.length) - var_d) < 0x20);
        require(!bytes1(breaker));
        require(!0x2710 < getTotalPooledWEMIXWithFee);
        require(!(var_d.length) & ((0x2710 - getTotalPooledWEMIXWithFee) > (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff / var_d.length)));
        require(0x2710);
        var_c = pid;
        require(address(staking).code.length);
        (bool success, bytes memory ret0) = address(staking).Unresolved_1069f3b5(var_c); // staticcall
        var_d = var_d + (uint248(ret0.length + 0x1f));
        require(!((var_d + ret0.length) - var_d) < 0xa0);
        require(!((var_d + ret0.length) - var_d) < 0xa0);
        require(!((var_d + 0xa0) > 0xffffffffffffffff) | ((var_d + 0xa0) < var_d));
        var_d = var_d + 0xa0;
        require(!var_d.length > (~((var_d.length * (0x2710 - getTotalPooledWEMIXWithFee)) / 0x2710)));
        require(var_d.length + ((var_d.length * (0x2710 - getTotalPooledWEMIXWithFee)) / 0x2710));
        return arg0;
    }
    
    /// @custom:selector    0x095ea7b3
    /// @custom:signature   approve(address arg0, uint256 arg1) public returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function approve(address arg0, uint256 arg1) public returns (bool) {
        require(arg0 == (address(arg0)));
        require(address(msg.sender), "ERC20: approve to the zero address");
        require(address(arg0), "ERC20: approve to the zero address");
        var_a = address(arg0);
        storage_map_k[var_a] = arg1;
        emit Approval(address(msg.sender), address(arg0), arg1);
        return 0x01;
    }
    
    /// @custom:selector    0x0997e557
    /// @custom:signature   getPooledWEMIXBySharesWithFee(uint256 arg0) public returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function getPooledWEMIXBySharesWithFee(uint256 arg0) public returns (uint256) {
        require(totalSupply);
        var_b = pid;
        require(address(staking).code.length);
        (bool success, bytes memory ret0) = address(staking).Unresolved_aef92d66(var_b); // staticcall
        uint256 var_d = var_d + (uint248(ret0.length + 0x1f));
        require(!((var_d + ret0.length) - var_d) < 0x20);
        require(!(var_d.length) & (getTotalPooledWEMIXWithFee > (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff / var_d.length)));
        require(0x2710);
        var_c = pid;
        require(address(staking).code.length);
        (bool success, bytes memory ret0) = address(staking).Unresolved_1069f3b5(var_c); // staticcall
        var_d = var_d + (uint248(ret0.length + 0x1f));
        require(!((var_d + ret0.length) - var_d) < 0xa0);
        require(!((var_d + ret0.length) - var_d) < 0xa0);
        require(!((var_d + 0xa0) > 0xffffffffffffffff) | ((var_d + 0xa0) < var_d));
        var_d = var_d + 0xa0;
        require(!var_d.length > ~(var_d.length));
        require(!(var_d.length + var_d.length) < ((var_d.length * getTotalPooledWEMIXWithFee) / 0x2710));
        require(!(arg0) & ((var_d.length + var_d.length) - ((var_d.length * getTotalPooledWEMIXWithFee) / 0x2710) > (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff / arg0)));
        require(totalSupply);
        return (arg0 * ((var_d.length + var_d.length) - ((var_d.length * getTotalPooledWEMIXWithFee) / 0x2710))) / totalSupply;
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   transferOwnership(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function transferOwnership(address arg0) public {
        require(arg0 == (address(arg0)));
        require(msg.sender == (address(owner)), "Ownable: caller is not the owner");
        require(address(arg0), "Ownable: new owner is the zero address");
        owner = (address(arg0)) | (uint96(owner));
        emit OwnershipTransferred(address(owner), address(arg0));
    }
    
    /// @custom:selector    0xd0e30db0
    /// @custom:signature   deposit() public payable
    function deposit() public payable {
        require(!(bytes1(paused)), "Pausable: paused");
        require(!(store_o == 0x02), "ReentrancyGuard: reentrant call");
        store_o = 0x02;
        var_b = pid;
        require(address(staking).code.length);
        (bool success, bytes memory ret0) = address(staking).{ value: 0 ether }Unresolved_ddd5e1b2(var_b); // call
        require(!address(this).balance < address(this).balance);
        require(!(address(this).balance - address(this).balance) & (getTotalPooledWEMIXWithFee > (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff / (address(this).balance - address(this).balance))));
        require(0x2710);
        var_b = pid;
        require(address(staking).code.length);
        (bool success, bytes memory ret0) = address(staking).Unresolved_1069f3b5(var_b); // staticcall
        uint256 var_g = var_g + (uint248(ret0.length + 0x1f));
        require(!(((var_g + ret0.length) - var_g) < 0xa0), "ERC20: mint to the zero address");
        require(!(((var_g + ret0.length) - var_g) < 0xa0), "ERC20: mint to the zero address");
        require(!(((var_g + 0xa0) > 0xffffffffffffffff) | ((var_g + 0xa0) < var_g)), "ERC20: mint to the zero address");
        var_g = var_g + 0xa0;
        require(!(var_g.length > (~(address(this).balance - address(this).balance))), "ERC20: mint to the zero address");
        require(!((var_g.length + (address(this).balance - address(this).balance)) < ((address(this).balance - address(this).balance * getTotalPooledWEMIXWithFee) / 0x2710)), "ERC20: mint to the zero address");
        require((var_g.length + (address(this).balance - address(this).balance)) - ((address(this).balance - address(this).balance * getTotalPooledWEMIXWithFee) / 0x2710), "ERC20: mint to the zero address");
        require((var_g.length + (address(this).balance - address(this).balance)) - ((address(this).balance - address(this).balance * getTotalPooledWEMIXWithFee) / 0x2710), "ERC20: mint to the zero address");
        require(address(msg.sender), "ERC20: mint to the zero address");
        require(!(totalSupply > ~(msg.value)), "ERC20: mint to the zero address");
        require(!(((address(this).balance - address(this).balance * getTotalPooledWEMIXWithFee) / 0x2710) & (totalSupply > (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff / ((address(this).balance - address(this).balance * getTotalPooledWEMIXWithFee) / 0x2710)))), "ERC20: mint to the zero address");
        require((var_g.length + (address(this).balance - address(this).balance)) - ((address(this).balance - address(this).balance * getTotalPooledWEMIXWithFee) / 0x2710), "ERC20: mint to the zero address");
        require(address(msg.sender), "ERC20: mint to the zero address");
    }
    
    /// @custom:selector    0xb291809c
    /// @custom:signature   feeUpdate(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function feeUpdate(uint256 arg0) public {
        require(msg.sender == (address(owner)), "Ownable: caller is not the owner");
        require(!(arg0 > 0x2710), "StWEMIX::feeUpdate: INVALID_FEE.");
        getTotalPooledWEMIXWithFee = arg0;
        emit SetFee(getTotalPooledWEMIXWithFee, arg0);
    }
    
    /// @custom:selector    0xa9059cbb
    /// @custom:signature   transfer(address arg0, uint256 arg1) public returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function transfer(address arg0, uint256 arg1) public returns (bool) {
        require(arg0 == (address(arg0)));
        require(address(msg.sender), "ERC20: transfer amount exceeds balance");
        require(address(arg0), "ERC20: transfer amount exceeds balance");
        address var_a = address(msg.sender);
        require(!(storage_map_k[var_a] < arg1), "ERC20: transfer amount exceeds balance");
        var_a = address(msg.sender);
        storage_map_k[var_a] = storage_map_k[var_a] - arg1;
        var_a = address(arg0);
        require(!(storage_map_k[var_a] > ~(arg1)), "ERC20: transfer to the zero address");
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        storage_map_k[var_a] = storage_map_k[var_a] + arg1;
        emit Transfer(address(msg.sender), address(arg0), arg1);
        return 0x01;
    }
    
    /// @custom:selector    0x8456cb59
    /// @custom:signature   pause() public
    function pause() public {
        require(!(bytes1(paused)), "Pausable: paused");
        require(msg.sender == (address(breaker / 0x0100)), "StWEMIX::onlyBreaker: INVALID_BREAKER");
        require(!(bytes1(paused)), "Pausable: paused");
        paused = 0x01 | (uint248(paused));
        emit Paused(address(msg.sender));
    }
    
    /// @custom:selector    0x74899a7e
    /// @custom:signature   withdrawRequest(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function withdrawRequest(uint256 arg0) public payable {
        require(!(bytes1(paused)), "StWEMIX::_withdraw:NOT_ENOUGH_BALANCE");
        require(!(store_o == 0x02), "StWEMIX::_withdraw:NOT_ENOUGH_BALANCE");
        store_o = 0x02;
        address var_a = msg.sender;
        require(!(arg0 > storage_map_k[var_a]), "StWEMIX::_withdraw:NOT_ENOUGH_BALANCE");
        var_d = pid;
        require(address(staking).code.length);
        (bool success, bytes memory ret0) = address(staking).{ value: 0 ether }Unresolved_ddd5e1b2(var_d); // call
        require(!address(this).balance < address(this).balance);
        require(!(address(this).balance - address(this).balance) & (getTotalPooledWEMIXWithFee > (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff / (address(this).balance - address(this).balance))));
        require(0x2710);
        var_d = pid;
        require(address(staking).code.length);
        (bool success, bytes memory ret0) = address(staking).Unresolved_1069f3b5(var_d); // staticcall
        uint256 var_i = var_i + (uint248(ret0.length + 0x1f));
        require(!(((var_i + ret0.length) - var_i) < 0xa0), "ERC20: burn amount exceeds balance");
        require(!(((var_i + ret0.length) - var_i) < 0xa0), "ERC20: burn amount exceeds balance");
        require(!(((var_i + 0xa0) > 0xffffffffffffffff) | ((var_i + 0xa0) < var_i)), "ERC20: burn amount exceeds balance");
        var_i = var_i + 0xa0;
        require(!(var_i.length > (~(address(this).balance - address(this).balance))), "ERC20: burn amount exceeds balance");
        require(!((var_i.length + (address(this).balance - address(this).balance)) < ((address(this).balance - address(this).balance * getTotalPooledWEMIXWithFee) / 0x2710)), "ERC20: burn amount exceeds balance");
        require(totalSupply, "ERC20: burn amount exceeds balance");
        require(!(arg0 & ((var_i.length + (address(this).balance - address(this).balance)) - ((address(this).balance - address(this).balance * getTotalPooledWEMIXWithFee) / 0x2710) > (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff / arg0))), "ERC20: burn amount exceeds balance");
        require(totalSupply, "ERC20: burn amount exceeds balance");
        require((var_i.length + (address(this).balance - address(this).balance)) - ((address(this).balance - address(this).balance * getTotalPooledWEMIXWithFee) / 0x2710), "ERC20: burn amount exceeds balance");
        require(address(msg.sender), "ERC20: burn amount exceeds balance");
        var_a = address(msg.sender);
        require(!(storage_map_k[var_a] < arg0), "ERC20: burn amount exceeds balance");
        var_a = address(msg.sender);
        storage_map_k[var_a] = storage_map_k[var_a] - arg0;
        require(!(totalSupply < arg0), "ERC20: mint to the zero address");
        totalSupply = totalSupply - arg0;
        emit Transfer(address(msg.sender), 0, arg0);
        require(address(treasury), "ERC20: mint to the zero address");
        require(!(totalSupply > (~((address(this).balance - address(this).balance * getTotalPooledWEMIXWithFee) / 0x2710))), "ERC20: mint to the zero address");
    }
    
    /// @custom:selector    0xf0f44260
    /// @custom:signature   setTreasury(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setTreasury(address arg0) public {
        require(arg0 == (address(arg0)));
        require(msg.sender == (address(owner)), "Ownable: caller is not the owner");
        require(!(!address(arg0)), "StWEMIX::initialize: INVALID_ADDRESS.");
        require(!(!address(arg0)), "StWEMIX::initialize: INVALID_ADDRESS.");
        treasury = (address(arg0)) | (uint96(treasury));
        emit SetTreasury(address(arg0));
    }
    
    /// @custom:selector    0xcd6dc687
    /// @custom:signature   initialize(address arg0, uint256 arg1) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function initialize(address arg0, uint256 arg1) public {
        require(arg0 == (address(arg0)));
        require(!(!bytes1(store_p / 0x0100)), "Initializable: contract is already initialized");
        require(!(bytes1(store_p / 0x0100)), "Initializable: contract is already initialized");
        store_p = 0x0100 | (0x03 | (uint240(store_p)));
        require(msg.sender == (address(owner)), "Ownable: caller is not the owner");
        require(bytes1(store_p / 0x0100), "Initializable: contract is not initializing");
        require(bytes1(store_p / 0x0100), "Initializable: contract is not initializing");
        owner = (address(msg.sender)) | (uint96(owner));
        emit OwnershipTransferred(address(owner), address(msg.sender));
        uint256 var_b = arg1;
        uint256 var_c = address(this).balance;
        require(address(arg0).code.length);
        (bool success, bytes memory ret0) = address(arg0).{ value: var_c }Unresolved_6366ebe3(var_b); // call
        require(address(arg0), "StWEMIX: Wonder address should not be 0");
        staking = (address(arg0)) | (uint96(staking));
        pid = arg1;
        store_p = uint248(store_p);
        emit Initialized(0x03);
    }
    
    /// @custom:selector    0x70a08231
    /// @custom:signature   balanceOf(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function balanceOf(address arg0) public view returns (uint256) {
        require(arg0 == (address(arg0)));
        address var_a = address(arg0);
        return storage_map_k[var_a];
    }
    
    /// @custom:selector    0x7ca38cb8
    /// @custom:signature   Unresolved_7ca38cb8(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_7ca38cb8(uint256 arg0) public {
        require(msg.sender == (address(owner)), "Ownable: caller is not the owner");
        unresolved_f70e45ec = arg0;
        var_b = pid;
        require(address(staking).code.length);
        (bool success, bytes memory ret0) = address(staking).Unresolved_1069f3b5(var_b); // staticcall
        uint256 var_e = var_e + (uint248(ret0.length + 0x1f));
        require(!((var_e + ret0.length) - var_e) < 0xa0);
        require(!((var_e + ret0.length) - var_e) < 0xa0);
        require(!((var_e + 0xa0) > 0xffffffffffffffff) | ((var_e + 0xa0) < var_e));
        var_e = var_e + 0xa0;
        var_r = pid;
        require(address(staking).code.length);
        (bool success, bytes memory ret0) = address(staking).{ value: 0 ether }Unresolved_ddd5e1b2(var_r); // call
        require(!(address(this).balance < address(this).balance), "ERC20: mint to the zero address");
        require(!((address(this).balance - address(this).balance) & (getTotalPooledWEMIXWithFee > (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff / (address(this).balance - address(this).balance)))), "ERC20: mint to the zero address");
        require(0x2710, "ERC20: mint to the zero address");
        require(!(var_e.length > (~(address(this).balance - address(this).balance))), "ERC20: mint to the zero address");
        require(!((var_e.length + (address(this).balance - address(this).balance)) < ((address(this).balance - address(this).balance * getTotalPooledWEMIXWithFee) / 0x2710)), "ERC20: mint to the zero address");
        require((var_e.length + (address(this).balance - address(this).balance)) - ((address(this).balance - address(this).balance * getTotalPooledWEMIXWithFee) / 0x2710), "ERC20: mint to the zero address");
        require(address(treasury), "ERC20: mint to the zero address");
        require(!(totalSupply > (~((address(this).balance - address(this).balance * getTotalPooledWEMIXWithFee) / 0x2710))), "ERC20: mint to the zero address");
        require(!(((address(this).balance - address(this).balance * getTotalPooledWEMIXWithFee) / 0x2710) & (totalSupply > (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff / ((address(this).balance - address(this).balance * getTotalPooledWEMIXWithFee) / 0x2710)))), "ERC20: mint to the zero address");
        require((var_e.length + (address(this).balance - address(this).balance)) - ((address(this).balance - address(this).balance * getTotalPooledWEMIXWithFee) / 0x2710), "ERC20: mint to the zero address");
        require(address(treasury), "ERC20: mint to the zero address");
    }
    
    /// @custom:selector    0x1f72bfb3
    /// @custom:signature   getSharesByPooledWEMIXWithFee(uint256 arg0) public returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function getSharesByPooledWEMIXWithFee(uint256 arg0) public returns (uint256) {
        var_b = pid;
        require(address(staking).code.length);
        (bool success, bytes memory ret0) = address(staking).Unresolved_aef92d66(var_b); // staticcall
        uint256 var_d = var_d + (uint248(ret0.length + 0x1f));
        require(!((var_d + ret0.length) - var_d) < 0x20);
        require(!(var_d.length) & (getTotalPooledWEMIXWithFee > (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff / var_d.length)));
        require(0x2710);
        var_c = pid;
        require(address(staking).code.length);
        (bool success, bytes memory ret0) = address(staking).Unresolved_1069f3b5(var_c); // staticcall
        var_d = var_d + (uint248(ret0.length + 0x1f));
        require(!((var_d + ret0.length) - var_d) < 0xa0);
        require(!((var_d + ret0.length) - var_d) < 0xa0);
        require(!((var_d + 0xa0) > 0xffffffffffffffff) | ((var_d + 0xa0) < var_d));
        var_d = var_d + 0xa0;
        require(!var_d.length > ~(var_d.length));
        require(!(var_d.length + var_d.length) < ((var_d.length * getTotalPooledWEMIXWithFee) / 0x2710));
        require((var_d.length + var_d.length) - ((var_d.length * getTotalPooledWEMIXWithFee) / 0x2710));
        return arg0;
        require(!(arg0) & (totalSupply > (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff / arg0)));
        require((var_d.length + var_d.length) - ((var_d.length * getTotalPooledWEMIXWithFee) / 0x2710));
        return (arg0 * totalSupply) / ((var_d.length + var_d.length) - ((var_d.length * getTotalPooledWEMIXWithFee) / 0x2710));
    }
    
    /// @custom:selector    0x95d89b41
    /// @custom:signature   symbol() public view returns (string memory)
    function symbol() public view returns (string memory) {
        if (store_q) {
            if (!(store_q) == ((store_q >> 0x01) < 0x20)) {
                uint256 var_c = var_c + (0x20 + (((0x1f + (store_q >> 0x01)) / 0x20) * 0x20));
                if (store_q) {
                    if (!(store_q) == ((store_q >> 0x01) < 0x20)) {
                        if (!store_q >> 0x01) {
                            if (0x1f < (store_q >> 0x01)) {
                                var_a = 0x37;
                                if ((0x20 + var_c) + (store_q >> 0x01) > (0x20 + (0x20 + var_c))) {
                                    if (!0 > var_c.length) {
                                        return abi.encodePacked(0x20, var_c.length);
                                        return abi.encodePacked(0x20, var_c.length);
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xdd62ed3e
    /// @custom:signature   Unresolved_dd62ed3e(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_dd62ed3e(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   renounceOwnership() public
    function renounceOwnership() public {
        require(msg.sender == (address(owner)), "Ownable: caller is not the owner");
        owner = 0 | (uint96(owner));
        emit OwnershipTransferred(address(owner), 0);
    }
    
    /// @custom:selector    0x3f4ba83a
    /// @custom:signature   unpause() public
    function unpause() public {
        require(bytes1(paused), "Pausable: not paused");
        require(msg.sender == (address(breaker / 0x0100)), "StWEMIX::onlyBreaker: INVALID_BREAKER");
        require(bytes1(paused), "Pausable: not paused");
        paused = uint248(paused);
        emit Unpaused(address(msg.sender));
    }
}