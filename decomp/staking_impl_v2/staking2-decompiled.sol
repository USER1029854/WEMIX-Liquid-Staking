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
    uint256 public constant FEE_PRECISION = 10000;
    uint256 public constant unresolved_2540d52e = 31536000;
    uint256 public constant BASIS_POINTS_DIVISOR = 1000;
    uint256 public constant unresolved_f395125c = 31536000;
    
    mapping(bytes32 => bytes32) storage_map_u;
    mapping(bytes32 => bytes32) storage_map_p;
    mapping(bytes32 => bytes32) storage_map_am;
    mapping(bytes32 => bytes32) storage_map_aj;
    mapping(bytes32 => bytes32) storage_map_as;
    mapping(bytes32 => bytes32) storage_map_c;
    mapping(bytes32 => bytes32) storage_map_bl;
    mapping(bytes32 => bytes32) storage_map_ap;
    mapping(bytes32 => bytes32) storage_map_au;
    address public registry;
    bytes32 store_x;
    mapping(bytes32 => bytes32) storage_map_bv;
    mapping(bytes32 => bytes32) storage_map_e;
    mapping(bytes32 => bytes32) storage_map_ak;
    mapping(bytes32 => bytes32) storage_map_t;
    mapping(bytes32 => bytes32) storage_map_at;
    mapping(bytes32 => bytes32) storage_map_ba;
    mapping(bytes32 => bytes32) storage_map_bo;
    mapping(bytes32 => bytes32) storage_map_bj;
    mapping(bytes32 => bytes32) storage_map_bz;
    mapping(bytes32 => bytes32) storage_map_d;
    mapping(bytes32 => bytes32) storage_map_ce;
    mapping(bytes32 => bytes32) storage_map_bq;
    mapping(bytes32 => bytes32) storage_map_ch;
    mapping(bytes32 => bytes32) storage_map_k;
    mapping(bytes32 => bytes32) storage_map_bc;
    mapping(bytes32 => bytes32) storage_map_br;
    mapping(bytes32 => bytes32) storage_map_cj;
    mapping(bytes32 => bytes32) storage_map_a;
    mapping(bytes32 => bytes32) storage_map_ca;
    mapping(bytes32 => bytes32) storage_map_i;
    bytes32 store_cm;
    uint256 public unresolved_1a740e52;
    mapping(bytes32 => bytes32) storage_map_bh;
    mapping(bytes32 => bytes32) storage_map_cc;
    mapping(bytes32 => bytes32) storage_map_cg;
    address public platformFeeCollector;
    mapping(bytes32 => bytes32) storage_map_az;
    mapping(bytes32 => bytes32) storage_map_f;
    mapping(bytes32 => bytes32) storage_map_j;
    mapping(bytes32 => bytes32) storage_map_be;
    mapping(bytes32 => bytes32) storage_map_aa;
    mapping(bytes32 => bytes32) storage_map_av;
    mapping(bytes32 => bytes32) storage_map_g;
    mapping(bytes32 => bytes32) storage_map_n;
    mapping(bytes32 => bytes32) storage_map_cf;
    mapping(bytes32 => bytes32) storage_map_ci;
    mapping(bytes32 => bytes32) storage_map_b;
    mapping(bytes32 => bytes32) storage_map_cl;
    mapping(bytes32 => bytes32) storage_map_cq;
    mapping(bytes32 => bytes32) storage_map_ar;
    mapping(bytes32 => bytes32) storage_map_ai;
    mapping(bytes32 => bytes32) storage_map_bn;
    uint256 public unresolved_3bfae9fe;
    mapping(bytes32 => bytes32) storage_map_ah;
    mapping(bytes32 => bytes32) storage_map_bm;
    address public governance;
    mapping(bytes32 => bytes32) storage_map_bs;
    mapping(bytes32 => bytes32) storage_map_z;
    mapping(bytes32 => bytes32) storage_map_s;
    mapping(bytes32 => bytes32) storage_map_ay;
    mapping(bytes32 => bytes32) storage_map_bp;
    mapping(bytes32 => bytes32) storage_map_ac;
    address public owner;
    mapping(bytes32 => bytes32) storage_map_bw;
    mapping(bytes32 => bytes32) storage_map_bt;
    mapping(bytes32 => bytes32) storage_map_by;
    mapping(bytes32 => bytes32) storage_map_m;
    mapping(bytes32 => bytes32) storage_map_ax;
    mapping(bytes32 => bytes32) storage_map_q;
    mapping(bytes32 => bytes32) storage_map_ae;
    mapping(bytes32 => bytes32) storage_map_bi;
    mapping(bytes32 => bytes32) storage_map_bk;
    mapping(bytes32 => bytes32) storage_map_v;
    address public governanceStaking;
    mapping(bytes32 => bytes32) storage_map_an;
    mapping(bytes32 => bytes32) storage_map_l;
    mapping(bytes32 => bytes32) storage_map_h;
    mapping(bytes32 => bytes32) storage_map_r;
    mapping(bytes32 => bytes32) storage_map_ab;
    mapping(bytes32 => bytes32) storage_map_af;
    uint256 public platformFeeRatio;
    mapping(bytes32 => bytes32) storage_map_bu;
    uint256 public version;
    mapping(bytes32 => bytes32) storage_map_al;
    uint256 public poolLength;
    mapping(bytes32 => bytes32) storage_map_bf;
    mapping(bytes32 => bytes32) storage_map_ag;
    mapping(bytes32 => bytes32) storage_map_cb;
    address public withdrawalNFT;
    mapping(bytes32 => bytes32) storage_map_aw;
    mapping(bytes32 => bytes32) storage_map_co;
    mapping(bytes32 => bytes32) storage_map_o;
    mapping(bytes32 => bytes32) storage_map_aq;
    mapping(bytes32 => bytes32) storage_map_cd;
    mapping(bytes32 => bytes32) storage_map_ck;
    mapping(bytes32 => bytes32) storage_map_ad;
    
    event LockContract(uint256);
    event SetWithdrawalNFT(address, address);
    event Event_ef587cef();
    event SetPlatformFeeRatio(uint256, uint256);
    event UnlockContract(uint256);
    event SetUnbondTime(uint256);
    event SetMultiplierPointBasis(uint256, uint256);
    event Harvest(address, uint256, uint256);
    event SetPoolBreaker(uint256, address);
    event SetRewardFeeRatio(uint256, uint256, uint256);
    event SetFeeCollector(address, address);
    event SetRewardFeeRatioRequestDelay(uint256, uint256);
    event LogUpdatePool(uint256, uint256, uint256, uint256);
    event SetPoolBreakerSetter(uint256, address);
    event OwnershipTransferred(address, address);
    
    /// @custom:selector    0xe0dd7d49
    /// @custom:signature   unlockContract(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function unlockContract(uint256 arg0) public {
        var_a = address(storage_map_a[var_a]);
        require(!storage_map_a[var_a], "STAKING: pool does not exist");
        var_a = address(storage_map_a[var_a]);
        require(arg0 == storage_map_a[var_a], "STAKING: pool does not exist");
        var_a = arg0;
        require(msg.sender == (address(storage_map_b[var_a] / 0x010000)), "STAKING: Caller is not Breaker.");
        require(bytes1(storage_map_b[var_a] / 0x0100), "STAKING: NOT EMERGENCY!");
        storage_map_b[var_a] = uint248(storage_map_b[var_a]);
        emit UnlockContract(arg0);
        require(storage_map_a[var_a], "STAKING: pool does not exist");
    }
    
    /// @custom:selector    0x3b366f13
    /// @custom:signature   computePendingAmountReward(uint256 arg0, uint256 arg1, uint256 arg2) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function computePendingAmountReward(uint256 arg0, uint256 arg1, uint256 arg2) public pure returns (uint256) {
        require(!arg1 > ~(arg2));
        require(arg1 + arg2);
        require(!arg1 > ~(arg2));
        require(!(arg0) & (arg1 > (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff / arg0)));
        require(arg1 + arg2);
        return (arg0 * arg1) / (arg1 + arg2);
        return 0;
    }
    
    /// @custom:selector    0x51eb05a6
    /// @custom:signature   updatePool(uint256 arg0) public returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function updatePool(uint256 arg0) public returns (bool) {
        uint256 var_j = 0;
        uint256 var_r = arg0;
        require(bytes1(storage_map_d[var_r]));
        require(!(bytes1(storage_map_d[var_r])) == ((storage_map_d[var_r] >> 0x01) < 0x20));
        var_r = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_a = var_a + (0x20 + (((0x1f + (storage_map_d[var_r] >> 0x01)) / 0x20) * 0x20));
        require(bytes1(storage_map_d[var_r]));
        require(!(bytes1(storage_map_d[var_r])) == ((storage_map_d[var_r] >> 0x01) < 0x20));
        var_r = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(storage_map_d[var_r]) >> 0x01);
        require(0x1f < (storage_map_d[var_r] >> 0x01));
        var_r = keccak256(var_r) + 0x01;
        require((0x20 + var_a) + (storage_map_d[var_r] >> 0x01) > (0x20 + (0x20 + var_a)));
        require(var_am);
        require(!block.number > (var_an));
        require(!0 < (var_ar));
        require(!0 > (var_ar));
        return abi.encodePacked(0x20, address(var_a.length), 0x0200, var_bu, var_bv, var_bw, var_bx, var_by, var_bz, var_ca, var_cb, !(!var_cc), !(!var_cd), address(var_ce), address(var_cf), address(var_cg), var_ch, var_ci);
        return abi.encodePacked(0x20, address(var_a.length), 0x0200, var_bu, var_bv, var_bw, var_bx, var_by, var_bz, var_ca, var_cb, !(!var_cc), !(!var_cd), address(var_ce), address(var_cf), address(var_cg), var_ch, var_ci);
        var_r = arg0;
        require(address(storage_map_c[var_r]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_c[var_r]).getLastReward(); // staticcall
        var_a = var_a + (uint248(ret0.length + 0x1f));
        require(!((var_a + ret0.length) - var_a) < 0x20);
        var_r = arg0;
        require(address(storage_map_c[var_r]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_c[var_r]).{ value: var_j ether }update(); // call
        var_a = var_a + (uint248(ret0.length + 0x1f));
        if (!((var_a + ret0.length) - var_a) < 0x20) {
            require(!((var_a + ret0.length) - var_a) < 0x20);
            require(!var_az);
            require(!var_a.length < var_a.length);
            require(!(var_az) > (~(var_cj)));
            require(!(var_a.length - var_a.length) & (0x0de0b6b3a7640000 > (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff / (var_a.length - var_a.length))));
            var_r = arg0;
            storage_map_c[var_r] = (address(var_a.length)) | (uint96(storage_map_c[var_r]));
            require(var_az + (var_cj));
            require(bytes1(storage_map_d[var_r]));
            var_r = keccak256(var_r) + 0x01;
            require(!(bytes1(storage_map_d[var_r])) == ((storage_map_d[var_r] >> 0x01) < 0x20));
            require(var_ar);
            storage_map_d[var_r] = 0x01 + (var_ar + (var_ar));
            require(0x1f < (var_ar));
            require(!var_ar);
            require(!((0x20 + (var_ck)) + (var_cl)) > (0x20 + (var_ck)));
        }
    }
    
    /// @custom:selector    0x2f380b35
    /// @custom:signature   getPoolInfo(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function getPoolInfo(uint256 arg0) public view returns (bool) {
        uint256 var_r = arg0;
        require(bytes1(storage_map_d[var_r]));
        require(!(bytes1(storage_map_d[var_r])) == ((storage_map_d[var_r] >> 0x01) < 0x20));
        var_r = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_a = var_a + (0x20 + (((0x1f + (storage_map_d[var_r] >> 0x01)) / 0x20) * 0x20));
        require(bytes1(storage_map_d[var_r]));
        require(!(bytes1(storage_map_d[var_r])) == ((storage_map_d[var_r] >> 0x01) < 0x20));
        var_r = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(storage_map_d[var_r]) >> 0x01);
        require(0x1f < (storage_map_d[var_r] >> 0x01));
        var_r = keccak256(var_r) + 0x01;
        require((0x20 + var_a) + (storage_map_d[var_r] >> 0x01) > (0x20 + (0x20 + var_a)));
        require(!0 < (var_ap));
        require(!0 > (var_ap));
        return abi.encodePacked(0x20, address(var_a.length), 0x0200, var_bt, var_bu, var_bv, var_bw, var_bx, var_by, var_bz, var_ca, !(!var_cb), !(!var_cc), address(var_cd), address(var_ce), address(var_cf), var_cg, var_ch);
        return abi.encodePacked(0x20, address(var_a.length), 0x0200, var_bt, var_bu, var_bv, var_bw, var_bx, var_by, var_bz, var_ca, !(!var_cb), !(!var_cc), address(var_cd), address(var_ce), address(var_cf), var_cg, var_ch);
    }
    
    /// @custom:selector    0xc7c48a85
    /// @custom:signature   pendingMP(uint256 arg0, address arg1) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function pendingMP(uint256 arg0, address arg1) public view returns (uint256) {
        require(arg1 == (address(arg1)));
        var_a = address(arg1);
        var_a = address(arg1);
        var_c = 0x40 + var_c;
        require(!(storage_map_q[var_a]) == block.number);
        return 0;
        require(!block.number < (storage_map_q[var_a]));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(block.number - (storage_map_q[var_a])) & (var_c.length > (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff / (block.number - (storage_map_q[var_a])))));
    }
    
    /// @custom:selector    0xd2ecf943
    /// @custom:signature   Unresolved_d2ecf943(uint256 arg0) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_d2ecf943(uint256 arg0) public view returns (bytes memory) {
        uint256 var_b = arg0;
        return abi.encodePacked(storage_map_u[var_b], storage_map_v[var_b]);
    }
    
    /// @custom:selector    0x853828b6
    /// @custom:signature   withdrawAll() public
    function withdrawAll() public {
        require(!(store_x == 0x02), "ReentrancyGuard: reentrant call");
        store_x = 0x02;
        address var_b = msg.sender;
        require(address(withdrawalNFT).code.length);
        (bool success, bytes memory ret0) = address(withdrawalNFT).Unresolved_040bfbcf(var_b); // staticcall
        uint256 var_e = var_e + (uint248(ret0.length + 0x1f));
        require(!((var_e + ret0.length) - var_e) < 0x20);
        require(!var_e.length > 0xffffffffffffffff);
        require(((var_e + var_e.length) + 0x1f) < (var_e + ret0.length));
        require(!(var_f) > 0xffffffffffffffff);
        require(!((var_e + (uint248(((var_i << 0x05) + 0x20) + 0x1f))) < var_e) | ((var_e + (uint248(((var_i << 0x05) + 0x20) + 0x1f))) > 0xffffffffffffffff));
        var_e = var_e + (uint248(((var_i << 0x05) + 0x20) + 0x1f));
        require(!(0x20 + ((var_e + var_e.length) + (var_i << 0x05))) > (var_e + ret0.length));
        require(!(0x20 + (var_e + var_e.length)) < (0x20 + ((var_e + var_e.length) + (var_i << 0x05))));
        var_d = var_l;
        require(address(withdrawalNFT).code.length);
        (bool success, bytes memory ret0) = address(withdrawalNFT).Unresolved_99a904b5(var_d); // staticcall
        var_e = var_e + (uint248(ret0.length + 0x1f));
        require(!(((var_e + ret0.length) - var_e) < 0xe0), "STAKING: EMERGENCY!");
        require(!(((var_e + 0xe0) > 0xffffffffffffffff) | ((var_e + 0xe0) < var_e)), "STAKING: EMERGENCY!");
        var_e = var_e + 0xe0;
        require(var_x == (address(var_x)), "STAKING: EMERGENCY!");
        var_g = var_l;
        require(!(bytes1(storage_map_z[var_g] / 0x0100)), "STAKING: EMERGENCY!");
        address var_ab = address(msg.sender);
        require(address(withdrawalNFT).code.length);
        (bool success, bytes memory ret0) = address(withdrawalNFT).{ value: 0 ether }Unresolved_9dc29fac(var_ab); // call
        require(!(address(this).balance < (var_s)), "Address: unable to send value, recipient may have reverted");
        (bool success, bytes memory ret0) = address(msg.sender).transfer(var_s);
        require(ret0.length == 0, "Address: unable to send value, recipient may have reverted");
        require(var_o == 0x25, "STAKING: 37, 40 is stoped");
        require(!(var_o == 0x25), "STAKING: 37, 40 is stoped");
        var_g = var_o;
        require(!(bytes1(storage_map_aa[var_g])), "Removed Pool id");
        uint256 var_ar = 0;
        var_g = var_o;
        require(bytes1(storage_map_ab[var_g]));
        require(!(bytes1(storage_map_ab[var_g])) == ((storage_map_ab[var_g] >> 0x01) < 0x20));
        var_g = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_e = var_e + (0x20 + (((0x1f + (storage_map_ab[var_g] >> 0x01)) / 0x20) * 0x20));
        require(bytes1(storage_map_ab[var_g]));
        require(!(bytes1(storage_map_ab[var_g])) == ((storage_map_ab[var_g] >> 0x01) < 0x20));
        var_g = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(storage_map_ab[var_g]) >> 0x01);
        require(0x1f < (storage_map_ab[var_g] >> 0x01));
        uint256 var_g = keccak256(var_g) + 0x01;
        require((0x20 + var_e) + (storage_map_ab[var_g] >> 0x01) > (0x20 + (0x20 + var_e)));
        require(var_u);
        require(!block.number > (var_bm));
        require(!(var_bn) < (var_bo));
        var_g = var_o;
        require(address(storage_map_aa[var_g]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_aa[var_g]).getLastReward(); // staticcall
        var_e = var_e + (uint248(ret0.length + 0x1f));
        require(!((var_e + ret0.length) - var_e) < 0x20);
        var_g = var_o;
        require(address(storage_map_aa[var_g]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_aa[var_g]).{ value: var_ar ether }update(); // call
        var_e = var_e + (uint248(ret0.length + 0x1f));
        if (!((var_e + ret0.length) - var_e) < 0x20) {
            require(!((var_e + ret0.length) - var_e) < 0x20);
            require(!var_w);
            require(!var_e.length < var_e.length);
            require(!(var_w) > (~(var_bq)));
            require(!(var_e.length - var_e.length) & (0x0de0b6b3a7640000 > (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff / (var_e.length - var_e.length))));
            var_g = var_o;
            storage_map_aa[var_g] = (address(var_e.length)) | (uint96(storage_map_aa[var_g]));
            require(var_w + (var_bq));
            require(bytes1(storage_map_ab[var_g]));
            var_g = keccak256(var_g) + 0x01;
            require(!(bytes1(storage_map_ab[var_g])) == ((storage_map_ab[var_g] >> 0x01) < 0x20));
            require(var_br);
            storage_map_ab[var_g] = 0x01 + (var_br + (var_br));
            require(0x1f < (var_br));
            require(!var_br);
            require(!((0x20 + (var_o)) + (var_bs)) > (0x20 + (var_o)));
        }
        store_x = 0x01;
    }
    
    /// @custom:selector    0xbbc26113
    /// @custom:signature   ncpToIdx(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function ncpToIdx(address arg0) public view returns (uint256) {
        require(arg0 == (address(arg0)));
        address var_b = arg0;
        return storage_map_u[var_b];
    }
    
    /// @custom:selector    0xe4e09818
    /// @custom:signature   Unresolved_e4e09818(uint256 arg0, uint256 arg1, uint256 arg2, address arg3, uint256 arg4) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_e4e09818(uint256 arg0, uint256 arg1, uint256 arg2, address arg3, uint256 arg4) public pure {
        require(arg3 == (address(arg3)));
        require(arg4 == arg4);
    }
    
    /// @custom:selector    0x95a12a77
    /// @custom:signature   Unresolved_95a12a77(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_95a12a77(uint256 arg0) public {
        require(!(store_x == 0x02), "STAKING: EMERGENCY!");
        store_x = 0x02;
        uint256 var_a = arg0;
        require(!(bytes1(storage_map_ap[var_a] / 0x0100)), "STAKING: EMERGENCY!");
        require(!(!0x25 == arg0), "STAKING: 37, 40 is stoped");
        require(!(0x25 == arg0), "STAKING: 37, 40 is stoped");
        var_a = arg0;
        require(!(bytes1(storage_map_a[var_a])), "Removed Pool id");
        uint256 var_t = 0;
        var_a = arg0;
        require(bytes1(storage_map_q[var_a]));
        require(!(bytes1(storage_map_q[var_a])) == ((storage_map_q[var_a] >> 0x01) < 0x20));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_g = var_g + (0x20 + (((0x1f + (storage_map_q[var_a] >> 0x01)) / 0x20) * 0x20));
        require(bytes1(storage_map_q[var_a]));
        require(!(bytes1(storage_map_q[var_a])) == ((storage_map_q[var_a] >> 0x01) < 0x20));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(storage_map_q[var_a]) >> 0x01);
        require(0x1f < (storage_map_q[var_a] >> 0x01));
        var_a = keccak256(var_a) + 0x01;
        require((0x20 + var_g) + (storage_map_q[var_a] >> 0x01) > (0x20 + (0x20 + var_g)));
        require(var_ap);
        require(!block.number > (var_aq));
        uint256 var_ar = arg0;
        require(address(withdrawalNFT).code.length);
        (bool success, bytes memory ret0) = address(withdrawalNFT).Unresolved_ac261e03(var_ar); // staticcall
        var_g = var_g + (uint248(ret0.length + 0x1f));
        require(!((var_g + ret0.length) - var_g) < 0x20);
        require(!var_g.length > 0xffffffffffffffff);
        require(((var_g + var_g.length) + 0x1f) < (var_g + ret0.length));
        require(!(var_at) > 0xffffffffffffffff);
        require(!((var_g + (uint248(((var_au << 0x05) + 0x20) + 0x1f))) < var_g) | ((var_g + (uint248(((var_au << 0x05) + 0x20) + 0x1f))) > 0xffffffffffffffff));
        var_g = var_g + (uint248(((var_au << 0x05) + 0x20) + 0x1f));
        require(!(0x20 + ((var_g + var_g.length) + (var_au << 0x05))) > (var_g + ret0.length));
        require(!(0x20 + (var_g + var_g.length)) < (0x20 + ((var_g + var_g.length) + (var_au << 0x05))));
        uint256 var_ax = var_ay;
        require(address(withdrawalNFT).code.length);
        (bool success, bytes memory ret0) = address(withdrawalNFT).Unresolved_99a904b5(var_ax); // staticcall
        var_g = var_g + (uint248(ret0.length + 0x1f));
        require(!((var_g + ret0.length) - var_g) < 0xe0);
        require(!((var_g + 0xe0) > 0xffffffffffffffff) | ((var_g + 0xe0) < var_g));
        var_g = var_g + 0xe0;
        require(var_bj == (address(var_bj)));
        address var_bm = address(msg.sender);
        require(address(withdrawalNFT).code.length);
        (bool success, bytes memory ret0) = address(withdrawalNFT).{ value: var_t ether }Unresolved_9dc29fac(var_bm); // call
        require(!(address(this).balance < (var_bf)), "Address: unable to send value, recipient may have reverted");
        (bool success, bytes memory ret0) = address(msg.sender).transfer(var_bf);
        require(ret0.length == 0, "Address: unable to send value, recipient may have reverted");
        require(!(0 > (~(var_bf))), "Address: insufficient balance");
        require(!(0 < (var_bt)), "Address: insufficient balance");
        require(!(0 > (var_bt)), "Address: insufficient balance");
        emit Event_ef587cef(address(msg.sender), arg0, address(var_by), address(var_bq), 0x80, var_bw, address(msg.sender), var_bt);
        require(!(0 == 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff), "Address: insufficient balance");
        require(!(var_bz) < 0);
        var_a = arg0;
        require(address(storage_map_a[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_a[var_a]).getLastReward(); // staticcall
        var_g = var_g + (uint248(ret0.length + 0x1f));
        require(!((var_g + ret0.length) - var_g) < 0x20);
        var_a = arg0;
        require(address(storage_map_a[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_a[var_a]).{ value: var_t ether }update(); // call
        var_g = var_g + (uint248(ret0.length + 0x1f));
        require(!((var_g + ret0.length) - var_g) < 0x20);
        require(!var_bi);
        require(!var_g.length < var_g.length);
        require(!(var_bi) > (~(var_bq)));
        require(!(var_g.length - var_g.length) & (0x0de0b6b3a7640000 > (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff / (var_g.length - var_g.length))));
        require(var_bi + (var_bq));
        var_a = arg0;
        storage_map_a[var_a] = (address(var_g.length)) | (uint96(storage_map_a[var_a]));
        require(bytes1(storage_map_q[var_a]));
        require(!(bytes1(storage_map_q[var_a])) == ((storage_map_q[var_a] >> 0x01) < 0x20));
        var_a = keccak256(var_a) + 0x01;
        require(var_ca);
        require(0x1f < (var_ca));
        storage_map_q[var_a] = 0x01 + (var_ca + (var_ca));
        require(!var_ca);
        require(!((0x20 + (var_bb)) + (var_cb)) > (0x20 + (var_bb)));
        require(!(keccak256(var_a) + ((0x1f + (storage_map_q[var_a] >> 0x01)) / 0x20)) > keccak256(var_a));
        storage_map_r[var_a] = var_cc;
        storage_map_s[var_a] = var_bf;
        storage_map_t[var_a] = var_ap;
        storage_map_aq[var_a] = var_bi;
        storage_map_ar[var_a] = var_bj;
        storage_map_as[var_a] = var_cd;
        storage_map_at[var_a] = var_ce;
        storage_map_au[var_a] = var_cf;
        storage_map_b[var_a] = (address(var_cg) * 0x010000) | (uint96((0x0100 * (var_ch)) | (uint248(var_ci) | (uint240(storage_map_b[var_a])))));
        storage_map_av[var_a] = (address(var_cj)) | (uint96(storage_map_av[var_a]));
        storage_map_aw[var_a] = (address(var_ck)) | (uint96(storage_map_aw[var_a]));
        storage_map_ax[var_a] = var_cl;
        emit LogUpdatePool(arg0, var_ap, var_bi, var_cc);
        var_ax = arg0;
        uint256 var_cm = msg.sender;
        require(address(withdrawalNFT).code.length);
        (bool success, bytes memory ret0) = address(withdrawalNFT).getWithdrawableTokenListWithPid(var_ax, var_cm); // staticcall
    }
    
    /// @custom:selector    0x7d3824d9
    /// @custom:signature   setPoolBreaker(uint256 arg0, address arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function setPoolBreaker(uint256 arg0, address arg1) public {
        require(arg1 == (address(arg1)));
        require(address(arg1), "STAKING: pool does not exist");
        var_a = address(storage_map_a[var_a]);
        require(!storage_map_a[var_a], "STAKING: pool does not exist");
        var_a = address(storage_map_a[var_a]);
        require(arg0 == storage_map_a[var_a], "STAKING: pool does not exist");
        var_a = arg0;
        require(!(bytes1(storage_map_ap[var_a] / 0x0100)), "STAKING: EMERGENCY!");
        var_a = arg0;
        require(msg.sender == (address(storage_map_av[var_a])), "STAKING: Caller is not BreakerSetter.");
        storage_map_b[var_a] = (address(arg1) * 0x010000) | (uint96(storage_map_b[var_a]));
        emit SetPoolBreaker(arg0, address(arg1));
        require(storage_map_a[var_a], "STAKING: pool does not exist");
    }
    
    /// @custom:selector    0x98969e82
    /// @custom:signature   pendingReward(uint256 arg0, address arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function pendingReward(uint256 arg0, address arg1) public {
        require(arg1 == (address(arg1)));
        uint256 var_a = arg0;
        require(bytes1(storage_map_q[var_a]));
        require(!(bytes1(storage_map_q[var_a])) == ((storage_map_q[var_a] >> 0x01) < 0x20));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_c = var_c + (0x20 + (((0x1f + (storage_map_q[var_a] >> 0x01)) / 0x20) * 0x20));
        require(bytes1(storage_map_q[var_a]));
        require(!(bytes1(storage_map_q[var_a])) == ((storage_map_q[var_a] >> 0x01) < 0x20));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(storage_map_q[var_a]) >> 0x01);
        require(0x1f < (storage_map_q[var_a] >> 0x01));
        var_a = keccak256(var_a) + 0x01;
        require((0x20 + var_c) + (storage_map_q[var_a] >> 0x01) > (0x20 + (0x20 + var_c)));
        var_a = address(arg1);
        var_a = address(arg1);
        var_a = arg0;
        require(address(storage_map_a[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_a[var_a]).getLastReward(); // staticcall
        var_c = var_c + (uint248(ret0.length + 0x1f));
        if (!((var_c + ret0.length) - var_c) < 0x20) {
            require(!((var_c + ret0.length) - var_c) < 0x20);
            require(!block.number > (var_ad));
            require(!block.number > (var_ad));
            require(!var_c.length > ~(var_c.length));
            require(!(var_c.length + var_c.length) & (var_ae > (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff / (var_c.length + var_c.length))));
            require(0x0de0b6b3a7640000);
            require(!((var_c.length + var_c.length) * (var_ae) / 0x0de0b6b3a7640000) < (var_af));
            var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
            require(!(address(storage_map_a[var_a]).balance) < var_c.length);
        }
    }
    
    /// @custom:selector    0x03ba14bc
    /// @custom:signature   Unresolved_03ba14bc(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_03ba14bc(address arg0) public pure {
        require(!((var_a + 0x0140) < var_a) | ((var_a + 0x0140) > 0xffffffffffffffff));
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0xba3b50a6
    /// @custom:signature   setRewardFeeRatioRequest(uint256 arg0, uint256 arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function setRewardFeeRatioRequest(uint256 arg0, uint256 arg1) public {
        uint256 var_a = arg0;
        address var_d = msg.sender;
        require(address(storage_map_a[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_a[var_a]).Unresolved_e0e3671c(var_d); // staticcall
        uint256 var_e = var_e + (uint248(ret0.length + 0x1f));
        require(!((((var_e + ret0.length) - var_e) < 0x20)), "Only rewarder owner can call this function.");
        require(var_e.length == var_e.length, "Only rewarder owner can call this function.");
        require(var_e.length, "Only rewarder owner can call this function.");
        var_a = address(storage_map_a[var_a]);
        require(!storage_map_a[var_a], "STAKING: pool does not exist");
        var_a = address(storage_map_a[var_a]);
        require(arg0 == storage_map_a[var_a], "STAKING: pool does not exist");
        var_a = arg0;
        require(!(bytes1(storage_map_ap[var_a] / 0x0100)), "STAKING: EMERGENCY!");
        var_a = arg0;
        require(!(storage_map_bc[var_a]), "Staking::setRewardFeeRatioRequest: INVALID_FEE_RATIO.");
        require(!(arg1 < 0x2710), "Staking::setRewardFeeRatioRequest: INVALID_FEE_RATIO.");
        require(arg1 < 0x2710, "Staking::setRewardFeeRatioRequest: INVALID_FEE_RATIO.");
        require(!(block.number > ~(unresolved_3bfae9fe)), "Staking::setRewardFeeRatioRequest: INVALID_FEE_RATIO.");
        var_a = arg0;
        require(!(0x96 & (storage_map_bc[var_a] > 0x01b4e81b4e81b4e81b4e81b4e81b4e81b4e81b4e81b4e81b4e81b4e81b4e81b4)), "Staking::setRewardFeeRatioRequest: INVALID_FEE_RATIO.");
        require(0x64, "Staking::setRewardFeeRatioRequest: INVALID_FEE_RATIO.");
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(arg1 > 0x64), "Staking::setRewardFeeRatioRequest: INVALID_FEE_RATIO.");
        require(storage_map_a[var_a], "STAKING: pool does not exist");
    }
    
    /// @custom:selector    0x8e478cab
    /// @custom:signature   isRewarder(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function isRewarder(address arg0) public view returns (bool) {
        require(arg0 == (address(arg0)));
        address var_b = arg0;
        return !(!bytes1(storage_map_u[var_b]));
    }
    
    /// @custom:selector    0xa91ee0dc
    /// @custom:signature   setRegistry(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setRegistry(address arg0) public {
        require(arg0 == (address(arg0)));
        require(msg.sender == (address(owner)), "Ownable: caller is not the owner");
        require(address(arg0), "Invalid contract address");
        registry = (address(arg0)) | (uint96(registry));
    }
    
    /// @custom:selector    0x7af01d47
    /// @custom:signature   getFeeRequestInfo(uint256 arg0) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function getFeeRequestInfo(uint256 arg0) public view returns (bytes memory) {
        uint256 var_d = arg0;
        var_a = 0x40 + var_a;
        return abi.encodePacked(var_a.length, var_k);
    }
    
    /// @custom:selector    0x6365530e
    /// @custom:signature   setPoolBreakerSetter(uint256 arg0, address arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function setPoolBreakerSetter(uint256 arg0, address arg1) public {
        require(arg1 == (address(arg1)));
        require(address(arg1), "STAKING: pool does not exist");
        var_a = address(storage_map_a[var_a]);
        require(!storage_map_a[var_a], "STAKING: pool does not exist");
        var_a = address(storage_map_a[var_a]);
        require(arg0 == storage_map_a[var_a], "STAKING: pool does not exist");
        var_a = arg0;
        require(!(bytes1(storage_map_ap[var_a] / 0x0100)), "STAKING: EMERGENCY!");
        var_a = arg0;
        require(msg.sender == (address(storage_map_av[var_a])), "STAKING: Caller is not BreakerSetter.");
        storage_map_av[var_a] = (address(arg1)) | (uint96(storage_map_av[var_a]));
        emit SetPoolBreakerSetter(arg0, address(arg1));
        require(storage_map_a[var_a], "STAKING: pool does not exist");
    }
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   renounceOwnership() public
    function renounceOwnership() public {
        require(msg.sender == (address(owner)), "Ownable: caller is not the owner");
        owner = 0 | (uint96(owner));
        emit OwnershipTransferred(address(owner), 0);
    }
    
    /// @custom:selector    0xe57abbab
    /// @custom:signature   setWithdrawalNFT(address arg0) public
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setWithdrawalNFT(address arg0) public {
        require(arg0 == (address(arg0)));
        require(msg.sender == (address(owner)), "Ownable: caller is not the owner");
        emit SetWithdrawalNFT(address(withdrawalNFT), address(arg0));
        withdrawalNFT = (address(arg0)) | (uint96(withdrawalNFT));
    }
    
    /// @custom:selector    0x06aa67f9
    /// @custom:signature   ncpWithdraw(uint256 arg0, address arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function ncpWithdraw(uint256 arg0, address arg1) public payable {
        require(arg1 == (address(arg1)));
        require(!store_x == 0x02);
        store_x = 0x02;
        var_b = 0x5374616b696e6700000000000000000000000000000000000000000000000000;
        require(address(registry).code.length);
        (bool success, bytes memory ret0) = address(registry).Unresolved_0d2020dd(var_b); // staticcall
        uint256 var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!((((var_c + ret0.length) - var_c) < 0x20)), "Only governance staking contract can call this function.");
        require(var_c.length == (address(var_c.length)), "Only governance staking contract can call this function.");
        require((address(msg.sender)) == (address(var_c.length)), "Only governance staking contract can call this function.");
        address var_i = address(arg1);
        require(storage_map_bh[var_i] == 0x25, "STAKING: 37, 40 is stoped");
        require(!(storage_map_bh[var_i] == 0x25), "STAKING: 37, 40 is stoped");
        var_i = storage_map_bh[var_i];
        require(address(storage_map_bh[var_i]));
        var_i = var_i;
        address var_e = var_i;
        require(address(registry).code.length);
        (bool success, bytes memory ret0) = address(registry).Unresolved_0d2020dd(var_e); // staticcall
        var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!((var_c + ret0.length) - var_c) < 0x20);
        require(var_c.length == (address(var_c.length)));
        var_i = storage_map_bh[var_i];
        address var_f = address(storage_map_bh[var_i]);
        require(address(var_c.length).code.length);
        (bool success, bytes memory ret0) = address(var_c.length).Unresolved_6f1e8533(var_f); // staticcall
        var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!(((var_c + ret0.length) - var_c) < 0x20), "STAKING: Pool is not NCP");
        require(var_c.length == var_c.length, "STAKING: Pool is not NCP");
        require(var_c.length, "STAKING: Pool is not NCP");
        var_i = storage_map_bh[var_i];
        require(!(bytes1(storage_map_bh[var_i])), "Removed Pool id");
        uint256 var_t = 0;
        var_i = storage_map_bh[var_i];
        require(bytes1(storage_map_bi[var_i]));
        require(!(bytes1(storage_map_bi[var_i])) == ((storage_map_bi[var_i] >> 0x01) < 0x20));
        var_i = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_c = var_c + (0x20 + (((0x1f + (storage_map_bi[var_i] >> 0x01)) / 0x20) * 0x20));
        require(bytes1(storage_map_bi[var_i]));
        require(!(bytes1(storage_map_bi[var_i])) == ((storage_map_bi[var_i] >> 0x01) < 0x20));
        var_i = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(storage_map_bi[var_i]) >> 0x01);
        require(0x1f < (storage_map_bi[var_i] >> 0x01));
        var_i = keccak256(var_i) + 0x01;
        require((0x20 + var_c) + (storage_map_bi[var_i] >> 0x01) > (0x20 + (0x20 + var_c)));
        require(var_av);
        require(!block.number > (var_aw));
        var_i = address(arg1);
        var_i = address(arg1);
        require(!storage_map_bh[var_i]);
        var_i = storage_map_bh[var_i];
        require(bytes1(storage_map_bi[var_i]));
        require(!(bytes1(storage_map_bi[var_i])) == ((storage_map_bi[var_i] >> 0x01) < 0x20));
        var_i = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_c = var_c + (0x20 + (((0x1f + (storage_map_bi[var_i] >> 0x01)) / 0x20) * 0x20));
        require(bytes1(storage_map_bi[var_i]));
        require(!(bytes1(storage_map_bi[var_i])) == ((storage_map_bi[var_i] >> 0x01) < 0x20));
        var_i = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(storage_map_bi[var_i]) >> 0x01);
        require(0x1f < (storage_map_bi[var_i] >> 0x01));
        var_i = keccak256(var_i) + 0x01;
        require((0x20 + var_c) + (storage_map_bi[var_i] >> 0x01) > (0x20 + (0x20 + var_c)));
        require(var_av);
        require(!block.number > (var_aw));
        var_i = address(arg1);
        var_i = address(arg1);
        require(!storage_map_bh[var_i] > ~(storage_map_bh[var_i]));
        var_i = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(storage_map_bh[var_i] + storage_map_bh[var_i]) & (var_ch > (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff / (storage_map_bh[var_i] + storage_map_bh[var_i]))));
        require(0x0de0b6b3a7640000);
        var_i = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(storage_map_bh[var_i] + storage_map_bh[var_i] * (var_ch) / 0x0de0b6b3a7640000) < (storage_map_bv[var_i]));
        var_i = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(storage_map_bw[var_i]) > (~((storage_map_bh[var_i] + storage_map_bh[var_i] * (var_ch) / 0x0de0b6b3a7640000) - (storage_map_bv[var_i]))));
        var_i = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        storage_map_bw[var_i] = (storage_map_bw[var_i]) + ((storage_map_bh[var_i] + storage_map_bh[var_i] * (var_ch) / 0x0de0b6b3a7640000) - (storage_map_bv[var_i]));
        require(!0x01);
        require(!0);
        var_i = storage_map_bh[var_i];
        address var_cj = address(arg1);
        uint256 var_ck = storage_map_bw[var_i];
        uint256 var_cl = address(var_cm);
        uint256 var_cn = var_co;
        require(address(storage_map_bh[var_i] / 0x01).code.length);
        (bool success, bytes memory ret0) = address(storage_map_bh[var_i] / 0x01).{ value: var_t ether }cehbdjakgfi(var_cj, var_ck, var_cl, var_cn); // call
        var_c = var_c + (uint248(ret0.length + 0x1f));
        if (!((var_c + ret0.length) - var_c) < 0x20) {
            emit Harvest(address(arg1), storage_map_bh[var_i], storage_map_bn[var_i]);
            require(!((var_c + ret0.length) - var_c) < 0x20);
            require(!0 < (var_ct));
        }
        require(!storage_map_bh[var_i] > ~(var_c.length));
        var_i = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(storage_map_bh[var_i] + var_c.length);
        require(!storage_map_bh[var_i] > ~(var_c.length));
        var_i = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!((storage_map_bh[var_i] + storage_map_bh[var_i] * (var_ch) / 0x0de0b6b3a7640000) - (storage_map_bv[var_i])) & (storage_map_bh[var_i] > (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff / ((storage_map_bh[var_i] + storage_map_bh[var_i] * (var_ch) / 0x0de0b6b3a7640000) - (storage_map_bv[var_i])))));
        var_i = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(storage_map_bh[var_i] + var_c.length);
        var_i = storage_map_bh[var_i];
        require(address(storage_map_bh[var_i]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_bh[var_i]).adfepixw(); // staticcall
        var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!((var_c + ret0.length) - var_c) < 0x20);
        var_i = storage_map_bh[var_i];
        require(address(storage_map_bh[var_i]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_bh[var_i]).{ value: var_t ether }adfepixw(); // call
        var_c = var_c + (uint248(ret0.length + 0x1f));
        if (!((var_c + ret0.length) - var_c) < 0x20) {
            require(!((var_c + ret0.length) - var_c) < 0x20);
            require(!var_cu);
            var_i = storage_map_bh[var_i];
            storage_map_bh[var_i] = (address(var_c.length)) | (uint96(storage_map_bh[var_i]));
            require(!var_c.length < var_c.length);
            require(bytes1(storage_map_bi[var_i]));
            var_i = keccak256(var_i) + 0x01;
            require(!(bytes1(storage_map_bi[var_i])) == ((storage_map_bi[var_i] >> 0x01) < 0x20));
            require(var_cv);
            storage_map_bi[var_i] = 0x01 + (var_cv + (var_cv));
            require(0x1f < (var_cv));
            require(!var_cv);
            require(!((0x20 + (var_cw)) + (var_cx)) > (0x20 + (var_cw)));
        }
        require(storage_map_bh[var_i]);
        var_i = var_i;
        address var_da = var_i;
        require(address(registry).code.length);
        (bool success, bytes memory ret0) = address(registry).getContractAddress(var_da); // staticcall
        var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!((var_c + ret0.length) - var_c) < 0x20);
        require(var_c.length == (address(var_c.length)));
        address var_db = msg.sender;
        require(address(var_c.length).code.length);
        (bool success, bytes memory ret0) = address(var_c.length).isStaker(var_db); // staticcall
        var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!((var_c + ret0.length) - var_c) < 0x20);
        require(var_c.length == var_c.length);
        require(!var_c.length);
        var_i = var_i;
        address var_dc = var_i;
        require(address(registry).code.length);
        (bool success, bytes memory ret0) = address(registry).getContractAddress(var_dc); // staticcall
        require(var_dd, "STAKING: Pool does not exist");
    }
    
    /// @custom:selector    0xa5b77325
    /// @custom:signature   setRewardFeeRatio(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function setRewardFeeRatio(uint256 arg0) public {
        uint256 var_a = arg0;
        address var_d = msg.sender;
        require(address(storage_map_a[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_a[var_a]).Unresolved_e0e3671c(var_d); // staticcall
        uint256 var_e = var_e + (uint248(ret0.length + 0x1f));
        require(!((((var_e + ret0.length) - var_e) < 0x20)), "Only rewarder owner can call this function.");
        require(var_e.length == var_e.length, "Only rewarder owner can call this function.");
        require(var_e.length, "Only rewarder owner can call this function.");
        var_a = address(storage_map_a[var_a]);
        require(!storage_map_a[var_a], "STAKING: pool does not exist");
        var_a = address(storage_map_a[var_a]);
        require(arg0 == storage_map_a[var_a], "STAKING: pool does not exist");
        var_a = arg0;
        require(!(bytes1(storage_map_ap[var_a] / 0x0100)), "STAKING: EMERGENCY!");
        var_a = arg0;
        require(!(block.number < (storage_map_az[var_a])), "STAKING: FeeRatio request is not ready.");
        var_a = arg0;
        require(storage_map_az[var_a], "fee Ratio is invalid");
        var_a = arg0;
        require(!(0x2710 < storage_map_a[var_a]), "fee Ratio is invalid");
        var_a = arg0;
        emit SetRewardFeeRatio(arg0, storage_map_bc[var_a], storage_map_a[var_a]);
        var_a = arg0;
        storage_map_bc[var_a] = storage_map_a[var_a];
        storage_map_a[var_a] = 0;
        storage_map_az[var_a] = 0;
        require(storage_map_a[var_a], "STAKING: pool does not exist");
    }
    
    /// @custom:selector    0xf70e663d
    /// @custom:signature   setPlatformFeeRatio(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function setPlatformFeeRatio(uint256 arg0) public {
        require(msg.sender == (address(owner)), "Ownable: caller is not the owner");
        require(arg0 < 0x2710, "Invalid platform fee ratio.");
        emit SetPlatformFeeRatio(platformFeeRatio, arg0);
        platformFeeRatio = arg0;
    }
    
    /// @custom:selector    0xaef92d66
    /// @custom:signature   Unresolved_aef92d66(uint256 arg0, address arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_aef92d66(uint256 arg0, address arg1) public {
        require(arg1 == (address(arg1)));
        uint256 var_a = arg0;
        require(bytes1(storage_map_q[var_a]));
        require(!(bytes1(storage_map_q[var_a])) == ((storage_map_q[var_a] >> 0x01) < 0x20));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_c = var_c + (0x20 + (((0x1f + (storage_map_q[var_a] >> 0x01)) / 0x20) * 0x20));
        require(bytes1(storage_map_q[var_a]));
        require(!(bytes1(storage_map_q[var_a])) == ((storage_map_q[var_a] >> 0x01) < 0x20));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(storage_map_q[var_a]) >> 0x01);
        require(0x1f < (storage_map_q[var_a] >> 0x01));
        var_a = keccak256(var_a) + 0x01;
        require((0x20 + var_c) + (storage_map_q[var_a] >> 0x01) > (0x20 + (0x20 + var_c)));
        var_a = address(arg1);
        var_a = address(arg1);
        var_a = arg0;
        require(address(storage_map_a[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_a[var_a]).getLastReward(); // staticcall
        var_c = var_c + (uint248(ret0.length + 0x1f));
        if (!((var_c + ret0.length) - var_c) < 0x20) {
            require(!((var_c + ret0.length) - var_c) < 0x20);
            require(!block.number > (var_ad));
            require(!block.number > (var_ad));
            require(!var_c.length > ~(var_c.length));
            require(!(var_c.length + var_c.length) & (var_ae > (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff / (var_c.length + var_c.length))));
            require(0x0de0b6b3a7640000);
            require(!((var_c.length + var_c.length) * (var_ae) / 0x0de0b6b3a7640000) < (var_af));
            var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
            require(!(address(storage_map_a[var_a]).balance) < var_c.length);
        }
    }
    
    /// @custom:selector    0x1069f3b5
    /// @custom:signature   getUserInfo(uint256 arg0, address arg1) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function getUserInfo(uint256 arg0, address arg1) public view returns (bytes memory) {
        require(arg1 == (address(arg1)));
        uint256 var_g = arg0;
        require(address(storage_map_aa[var_g]));
        var_g = address(arg1);
        var_a = var_a + 0xa0;
        return abi.encodePacked(var_a.length, var_w, var_x, var_y, var_z);
        var_a = 0xa0 + var_a;
        return abi.encodePacked(var_a.length, var_w, var_x, var_y, var_z);
    }
    
    /// @custom:selector    0x10a4f05e
    /// @custom:signature   getUserMPInfo(uint256 arg0, address arg1) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function getUserMPInfo(uint256 arg0, address arg1) public view returns (bytes memory) {
        require(arg1 == (address(arg1)));
        var_d = address(arg1);
        var_a = 0x40 + var_a;
        return abi.encodePacked(var_a.length, var_k);
    }
    
    /// @custom:selector    0xa38dcbd0
    /// @custom:signature   removePool(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function removePool(uint256 arg0) public {
        require(msg.sender == (address(owner)), "Ownable: caller is not the owner");
        var_e = address(storage_map_by[var_e]);
        require(!storage_map_by[var_e], "STAKING: pool does not exist");
        var_e = address(storage_map_by[var_e]);
        require(arg0 == storage_map_by[var_e], "STAKING: pool does not exist");
        var_b = 0x20;
        var_e = address(storage_map_by[var_e]);
        storage_map_by[var_e] = 0;
        var_e = arg0;
        storage_map_by[var_e] = 0x01 | (uint248(storage_map_by[var_e]));
        var_e = address(storage_map_by[var_e]);
        storage_map_by[var_e] = uint248(storage_map_by[var_e]);
        var_g = var_b + var_g;
        var_e = arg0;
        storage_map_by[var_e] = (address(var_g.length)) | (uint96(storage_map_by[var_e]));
        require(bytes1(storage_map_bz[var_e]), "STAKING: pool does not exist");
        require(!(bytes1(storage_map_bz[var_e]) == ((storage_map_bz[var_e] >> 0x01) < 0x20)), "STAKING: pool does not exist");
        var_e = keccak256(var_e) + 0x01;
        require(var_y, "STAKING: pool does not exist");
        require(0x1f < (var_y), "STAKING: pool does not exist");
        storage_map_bz[var_e] = 0x01 + (var_y + (var_y));
        require(!(var_y), "STAKING: pool does not exist");
        require(!((var_z + 0x20) + (var_aa) > (var_z + 0x20)), "STAKING: pool does not exist");
        require(!(keccak256(var_e) + ((0x1f + (storage_map_bz[var_e] >> 0x01)) / 0x20) > keccak256(var_e)), "STAKING: pool does not exist");
        storage_map_ca[var_e] = var_ab;
        storage_map_cb[var_e] = var_ac;
        storage_map_cc[var_e] = var_ad;
        storage_map_cd[var_e] = var_ae;
        storage_map_ce[var_e] = var_af;
        storage_map_cf[var_e] = var_ag;
        storage_map_cg[var_e] = var_ah;
        storage_map_ch[var_e] = var_ai;
        storage_map_ci[var_e] = (address(var_aj) * 0x010000) | (uint96((0x0100 * (var_ak)) | (uint248(var_al) | (uint240(storage_map_ci[var_e])))));
        storage_map_cj[var_e] = (address(var_am)) | (uint96(storage_map_cj[var_e]));
        storage_map_ck[var_e] = (address(var_an)) | (uint96(storage_map_ck[var_e]));
        storage_map_cl[var_e] = var_ao;
        var_e = arg0;
        storage_map_by[var_e] = uint96(storage_map_by[var_e]);
        require(store_cm, "STAKING: pool does not exist");
        var_e = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(storage_map_by[var_e], "STAKING: pool does not exist");
    }
    
    /// @custom:selector    0xb2eafd57
    /// @custom:signature   getRewarder(uint256 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function getRewarder(uint256 arg0) public view returns (address) {
        uint256 var_a = arg0;
        return address(storage_map_a[var_a]);
    }
    
    /// @custom:selector    0x979d25a2
    /// @custom:signature   pidMap(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function pidMap(uint256 arg0) public view returns (uint256) {
        uint256 var_b = arg0;
        return storage_map_u[var_b];
    }
    
    /// @custom:selector    0xc5c91c6a
    /// @custom:signature   Unresolved_c5c91c6a(uint256 arg0, uint256 arg1, uint256 arg2, address arg3, uint256 arg4) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_c5c91c6a(uint256 arg0, uint256 arg1, uint256 arg2, address arg3, uint256 arg4) public pure {
        require(arg3 == (address(arg3)));
        require(arg4 == arg4);
    }
    
    /// @custom:selector    0xc350a1b5
    /// @custom:signature   Unresolved_c350a1b5(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_c350a1b5(address arg0) public pure {
        require(arg0 == (address(arg0)));
    }
    
    /// @custom:selector    0x9e064993
    /// @custom:signature   lockContract(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function lockContract(uint256 arg0) public {
        var_a = address(storage_map_a[var_a]);
        require(!storage_map_a[var_a], "STAKING: pool does not exist");
        var_a = address(storage_map_a[var_a]);
        require(arg0 == storage_map_a[var_a], "STAKING: pool does not exist");
        var_a = arg0;
        require(!(bytes1(storage_map_ap[var_a] / 0x0100)), "STAKING: EMERGENCY!");
        var_a = arg0;
        require(msg.sender == (address(storage_map_b[var_a] / 0x010000)), "STAKING: Caller is not Breaker.");
        storage_map_b[var_a] = 0x0100 | (uint248(storage_map_b[var_a]));
        emit LockContract(arg0);
        require(storage_map_a[var_a], "STAKING: pool does not exist");
    }
    
    /// @custom:selector    0xa83207df
    /// @custom:signature   setMultiplierPointBasis(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function setMultiplierPointBasis(uint256 arg0) public {
        require(msg.sender == (address(owner)), "Ownable: caller is not the owner");
        unresolved_1a740e52 = arg0;
        emit SetMultiplierPointBasis(unresolved_1a740e52, arg0);
    }
    
    /// @custom:selector    0x57a5b58c
    /// @custom:signature   Unresolved_57a5b58c(uint256 arg0, uint256 arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_57a5b58c(uint256 arg0, uint256 arg1) public {
        require(!arg0 > 0xffffffffffffffff);
        require(!(arg0) > 0xffffffffffffffff);
        require(!0 < (arg0));
        require(0 < (arg0));
        uint256 var_p = 0;
        uint256 var_r = (0 + (0x20 + (arg0)));
        require(bytes1(storage_map_d[var_r]));
        require(!(bytes1(storage_map_d[var_r])) == ((storage_map_d[var_r] >> 0x01) < 0x20));
        var_r = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_a = var_a + (0x20 + (((0x1f + (storage_map_d[var_r] >> 0x01)) / 0x20) * 0x20));
        require(bytes1(storage_map_d[var_r]));
        require(!(bytes1(storage_map_d[var_r])) == ((storage_map_d[var_r] >> 0x01) < 0x20));
        var_r = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(storage_map_d[var_r]) >> 0x01);
        require(0x1f < (storage_map_d[var_r] >> 0x01));
        var_r = keccak256(var_r) + 0x01;
        require((0x20 + var_a) + (storage_map_d[var_r] >> 0x01) > (0x20 + (0x20 + var_a)));
        require(var_am);
        require(!block.number > (var_an));
        require(!0 == 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff);
        var_r = (0 + (0x20 + (arg0)));
        require(address(storage_map_c[var_r]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_c[var_r]).getLastReward(); // staticcall
        var_a = var_a + (uint248(ret0.length + 0x1f));
        require(!((var_a + ret0.length) - var_a) < 0x20);
        var_r = (0 + (0x20 + (arg0)));
        require(address(storage_map_c[var_r]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_c[var_r]).{ value: var_p ether }update(); // call
        var_a = var_a + (uint248(ret0.length + 0x1f));
        if (!((var_a + ret0.length) - var_a) < 0x20) {
            require(!((var_a + ret0.length) - var_a) < 0x20);
            require(!var_ap);
            require(!var_a.length < var_a.length);
            require(!(var_ap) > (~(var_aq)));
            require(!(var_a.length - var_a.length) & (0x0de0b6b3a7640000 > (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff / (var_a.length - var_a.length))));
            var_r = (0 + (0x20 + (arg0)));
            storage_map_c[var_r] = (address(var_a.length)) | (uint96(storage_map_c[var_r]));
            require(var_ap + (var_aq));
            require(bytes1(storage_map_d[var_r]));
            var_r = keccak256(var_r) + 0x01;
            require(!(bytes1(storage_map_d[var_r])) == ((storage_map_d[var_r] >> 0x01) < 0x20));
            require(var_ar);
            storage_map_d[var_r] = 0x01 + (var_ar + (var_ar));
            require(0x1f < (var_ar));
            require(!var_ar);
            require(!((0x20 + (var_as)) + (var_at)) > (0x20 + (var_as)));
        }
    }
    
    /// @custom:selector    0x0ad58d2f
    /// @custom:signature   withdraw(uint256 arg0, uint256 arg1, address arg2) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    function withdraw(uint256 arg0, uint256 arg1, address arg2) public {
        require(arg2 == (address(arg2)));
        require(!(store_x == 0x02), "STAKING: EMERGENCY!");
        store_x = 0x02;
        uint256 var_a = arg0;
        require(!(bytes1(storage_map_ap[var_a] / 0x0100)), "STAKING: EMERGENCY!");
        require(!(!0x25 == arg0), "STAKING: 37, 40 is stoped");
        require(!(0x25 == arg0), "STAKING: 37, 40 is stoped");
        uint256 var_p = 0;
        uint256 var_t = 0;
        var_a = arg0;
        require(bytes1(storage_map_q[var_a]));
        require(!(bytes1(storage_map_q[var_a])) == ((storage_map_q[var_a] >> 0x01) < 0x20));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_g = var_g + (0x20 + (((0x1f + (storage_map_q[var_a] >> 0x01)) / 0x20) * 0x20));
        require(bytes1(storage_map_q[var_a]));
        require(!(bytes1(storage_map_q[var_a])) == ((storage_map_q[var_a] >> 0x01) < 0x20));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(storage_map_q[var_a]) >> 0x01);
        require(0x1f < (storage_map_q[var_a] >> 0x01));
        var_a = keccak256(var_a) + 0x01;
        require((0x20 + var_g) + (storage_map_q[var_a] >> 0x01) > (0x20 + (0x20 + var_g)));
        require(var_ap);
        require(!block.number > (var_aq));
        require(arg1);
        uint256 var_ar = arg1;
        require(address(withdrawalNFT).code.length);
        (bool success, bytes memory ret0) = address(withdrawalNFT).Unresolved_99a904b5(var_ar); // staticcall
        var_g = var_g + (uint248(ret0.length + 0x1f));
        require(!((var_g + ret0.length) - var_g) < 0xe0);
        require(!((var_g + 0xe0) > 0xffffffffffffffff) | ((var_g + 0xe0) < var_g));
        var_g = var_g + 0xe0;
        require(var_bc == (address(var_bc)));
        require(!(var_be) == arg0);
        require(var_bf == arg0);
        address var_bh = address(arg2);
        require(address(withdrawalNFT).code.length);
        (bool success, bytes memory ret0) = address(withdrawalNFT).{ value: var_p ether }Unresolved_9dc29fac(var_bh); // call
        require(!(address(this).balance < (var_ay)), "Address: unable to send value, recipient may have reverted");
        (bool success, bytes memory ret0) = address(arg2).transfer(var_ay);
        require(ret0.length == 0, "Address: unable to send value, recipient may have reverted");
        require(!(var_bl < (var_bm)), "Address: insufficient balance");
        var_ar = arg0;
        address var_bn = address(arg2);
        require(address(withdrawalNFT).code.length);
        (bool success, bytes memory ret0) = address(withdrawalNFT).getFirstWithdrawableToken(var_ar, var_bn); // staticcall
        var_g = var_g + (uint248(ret0.length + 0x1f));
        require(!((var_g + ret0.length) - var_g) < 0x20);
        var_bn = var_g.length;
        require(address(withdrawalNFT).code.length);
        (bool success, bytes memory ret0) = address(withdrawalNFT).getWithdrawalRequestInfo(var_bn); // staticcall
        var_a = arg0;
        require(address(storage_map_a[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_a[var_a]).getLastReward(); // staticcall
        var_g = var_g + (uint248(ret0.length + 0x1f));
        require(!((var_g + ret0.length) - var_g) < 0x20);
        var_a = arg0;
        require(address(storage_map_a[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_a[var_a]).{ value: var_t ether }update(); // call
        var_g = var_g + (uint248(ret0.length + 0x1f));
        if (!((var_g + ret0.length) - var_g) < 0x20) {
            require(!((var_g + ret0.length) - var_g) < 0x20);
            require(!var_bb);
            require(!var_g.length < var_g.length);
            require(!(var_bb) > (~(var_bo)));
            require(!(var_g.length - var_g.length) & (0x0de0b6b3a7640000 > (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff / (var_g.length - var_g.length))));
            var_a = arg0;
            storage_map_a[var_a] = (address(var_g.length)) | (uint96(storage_map_a[var_a]));
            require(var_bb + (var_bo));
            require(bytes1(storage_map_q[var_a]));
            var_a = keccak256(var_a) + 0x01;
            require(!(bytes1(storage_map_q[var_a])) == ((storage_map_q[var_a] >> 0x01) < 0x20));
            require(var_bp);
            storage_map_q[var_a] = 0x01 + (var_bp + (var_bp));
            require(0x1f < (var_bp));
            require(!var_bp);
            require(!((0x20 + (var_au)) + (var_bq)) > (0x20 + (var_au)));
        }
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
    
    /// @custom:selector    0xd6597557
    /// @custom:signature   setFeeCollector(uint256 arg0, address arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function setFeeCollector(uint256 arg0, address arg1) public {
        require(arg1 == (address(arg1)));
        uint256 var_a = arg0;
        address var_d = msg.sender;
        require(address(storage_map_a[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_a[var_a]).Unresolved_e0e3671c(var_d); // staticcall
        uint256 var_e = var_e + (uint248(ret0.length + 0x1f));
        require(!((((var_e + ret0.length) - var_e) < 0x20)), "Only rewarder owner can call this function.");
        require(var_e.length == var_e.length, "Only rewarder owner can call this function.");
        require(var_e.length, "Only rewarder owner can call this function.");
        var_a = address(storage_map_a[var_a]);
        require(!storage_map_a[var_a], "STAKING: pool does not exist");
        var_a = address(storage_map_a[var_a]);
        require(arg0 == storage_map_a[var_a], "STAKING: pool does not exist");
        require(!(address(arg1)), "Staking::setFeeCollector: SAME_FEE_COLLECTOR.");
        var_a = arg0;
        require(!(address(storage_map_co[var_a]) == (address(arg1))), "Staking::setFeeCollector: SAME_FEE_COLLECTOR.");
        var_a = arg0;
        emit SetFeeCollector(address(storage_map_co[var_a]), address(arg1));
        var_a = arg0;
        storage_map_co[var_a] = (address(arg1)) | (uint96(storage_map_co[var_a]));
        require(storage_map_a[var_a], "STAKING: pool does not exist");
    }
    
    /// @custom:selector    0x0d37afb6
    /// @custom:signature   pendingRewardInfo(uint256 arg0, address arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function pendingRewardInfo(uint256 arg0, address arg1) public {
        require(arg1 == (address(arg1)));
        var_a = address(arg1);
        var_a = address(arg1);
        var_a = arg0;
        require(bytes1(storage_map_q[var_a]));
        require(!(bytes1(storage_map_q[var_a])) == ((storage_map_q[var_a] >> 0x01) < 0x20));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_c = var_c + (0x20 + (((0x1f + (storage_map_q[var_a] >> 0x01)) / 0x20) * 0x20));
        require(bytes1(storage_map_q[var_a]));
        require(!(bytes1(storage_map_q[var_a])) == ((storage_map_q[var_a] >> 0x01) < 0x20));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(storage_map_q[var_a]) >> 0x01);
        require(0x1f < (storage_map_q[var_a] >> 0x01));
        var_a = keccak256(var_a) + 0x01;
        require((0x20 + var_c) + (storage_map_q[var_a] >> 0x01) > (0x20 + (0x20 + var_c)));
        var_a = address(arg1);
        var_a = address(arg1);
        var_a = arg0;
        require(address(storage_map_a[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_a[var_a]).getLastReward(); // staticcall
        var_c = var_c + (uint248(ret0.length + 0x1f));
        if (!((var_c + ret0.length) - var_c) < 0x20) {
            require(!((var_c + ret0.length) - var_c) < 0x20);
            require(!block.number > (var_ak));
            require(!block.number > (var_ak));
            require(!var_c.length > ~(var_c.length));
            require(!(var_c.length + var_c.length) & (var_al > (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff / (var_c.length + var_c.length))));
            require(0x0de0b6b3a7640000);
            require(!((var_c.length + var_c.length) * (var_al) / 0x0de0b6b3a7640000) < (var_am));
            var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
            require(!(address(storage_map_a[var_a]).balance) < var_c.length);
        }
    }
    
    /// @custom:selector    0x3c49b527
    /// @custom:signature   updateMP(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function updateMP(uint256 arg0) public {
        require(!(store_x == 0x02), "Removed Pool id");
        store_x = 0x02;
        uint256 var_a = arg0;
        require(!(bytes1(storage_map_a[var_a])), "Removed Pool id");
        uint256 var_p = 0;
        var_a = arg0;
        require(bytes1(storage_map_q[var_a]));
        require(!(bytes1(storage_map_q[var_a])) == ((storage_map_q[var_a] >> 0x01) < 0x20));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_g = var_g + (0x20 + (((0x1f + (storage_map_q[var_a] >> 0x01)) / 0x20) * 0x20));
        require(bytes1(storage_map_q[var_a]));
        require(!(bytes1(storage_map_q[var_a])) == ((storage_map_q[var_a] >> 0x01) < 0x20));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(storage_map_q[var_a]) >> 0x01);
        require(0x1f < (storage_map_q[var_a] >> 0x01));
        var_a = keccak256(var_a) + 0x01;
        require((0x20 + var_g) + (storage_map_q[var_a] >> 0x01) > (0x20 + (0x20 + var_g)));
        require(var_ap);
        require(!block.number > (var_aq));
        var_a = msg.sender;
        var_a = msg.sender;
        var_g = 0x40 + var_g;
        require(!storage_map_a[var_a]);
        require(!(storage_map_cq[var_a]) > (~(var_as)));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(storage_map_cq[var_a] + (var_as)) & (var_at > (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff / (storage_map_cq[var_a] + (var_as)))));
        require(0x0de0b6b3a7640000);
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(storage_map_cq[var_a] + (var_as) * (var_at) / 0x0de0b6b3a7640000) < (storage_map_az[var_a]));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(storage_map_ay[var_a]) > (~((storage_map_cq[var_a] + (var_as) * (var_at) / 0x0de0b6b3a7640000) - (storage_map_az[var_a]))));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        storage_map_ay[var_a] = (storage_map_ay[var_a]) + ((storage_map_cq[var_a] + (var_as) * (var_at) / 0x0de0b6b3a7640000) - (storage_map_az[var_a]));
        require(!storage_map_a[var_a] > ~(var_g.length));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(storage_map_a[var_a] + var_g.length);
        require(!storage_map_a[var_a] > ~(var_g.length));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!((storage_map_cq[var_a] + (var_as) * (var_at) / 0x0de0b6b3a7640000) - (storage_map_az[var_a])) & (storage_map_a[var_a] > (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff / ((storage_map_cq[var_a] + (var_as) * (var_at) / 0x0de0b6b3a7640000) - (storage_map_az[var_a])))));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(storage_map_a[var_a] + var_g.length);
        var_a = arg0;
        require(address(storage_map_a[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_a[var_a]).getLastReward(); // staticcall
        var_g = var_g + (uint248(ret0.length + 0x1f));
        require(!((var_g + ret0.length) - var_g) < 0x20);
        var_a = arg0;
        require(address(storage_map_a[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_a[var_a]).{ value: var_p ether }update(); // call
        var_g = var_g + (uint248(ret0.length + 0x1f));
        if (!((var_g + ret0.length) - var_g) < 0x20) {
            require(!((var_g + ret0.length) - var_g) < 0x20);
            require(!var_au);
            var_a = arg0;
            storage_map_a[var_a] = (address(var_g.length)) | (uint96(storage_map_a[var_a]));
            require(!var_g.length < var_g.length);
            require(bytes1(storage_map_q[var_a]));
            var_a = keccak256(var_a) + 0x01;
            require(!(bytes1(storage_map_q[var_a])) == ((storage_map_q[var_a] >> 0x01) < 0x20));
            require(var_av);
            storage_map_q[var_a] = 0x01 + (var_av + (var_av));
            require(0x1f < (var_av));
            require(!var_av);
            require(!((0x20 + (var_aw)) + (var_ax)) > (0x20 + (var_aw)));
            storage_map_r[var_a] = var_at;
            storage_map_s[var_a] = var_ay;
            storage_map_t[var_a] = var_ap;
            storage_map_aq[var_a] = var_au;
            storage_map_ar[var_a] = var_az;
            storage_map_as[var_a] = var_ba;
            storage_map_at[var_a] = var_bb;
            storage_map_au[var_a] = var_bc;
            storage_map_b[var_a] = (address(var_bd) * 0x010000) | (uint96((0x0100 * (var_be)) | (uint248(var_bf) | (uint240(storage_map_b[var_a])))));
            storage_map_av[var_a] = (address(var_bg)) | (uint96(storage_map_av[var_a]));
            storage_map_aw[var_a] = (address(var_bh)) | (uint96(storage_map_aw[var_a]));
            storage_map_ax[var_a] = var_bi;
            emit LogUpdatePool(arg0, var_ap, var_au, var_at);
            var_a = msg.sender;
            var_a = msg.sender;
            require(!(keccak256(var_a) + ((0x1f + (storage_map_q[var_a] >> 0x01)) / 0x20)) > keccak256(var_a));
        }
    }
    
    /// @custom:selector    0xd8466121
    /// @custom:signature   compound(uint256 arg0, address arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function compound(uint256 arg0, address arg1) public {
        require(arg1 == (address(arg1)));
        require(!(store_x == 0x02), "STAKING: EMERGENCY!");
        store_x = 0x02;
        uint256 var_a = arg0;
        require(!(bytes1(storage_map_ap[var_a] / 0x0100)), "STAKING: EMERGENCY!");
        require(!(!0x25 == arg0), "STAKING: 37, 40 is stoped");
        require(!(0x25 == arg0), "STAKING: 37, 40 is stoped");
        var_a = arg0;
        require(!(bytes1(storage_map_a[var_a])), "Removed Pool id");
        var_a = arg0;
        address var_d = msg.sender;
        require(address(storage_map_a[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_a[var_a]).Unresolved_41f02c3d(var_d); // staticcall
        uint256 var_g = var_g + (uint248(ret0.length + 0x1f));
        require(!((var_g + ret0.length) - var_g) < 0x20);
        require(!var_g.length);
        var_a = arg0;
        require(address(storage_map_a[var_a]));
        var_a = arg0;
        require(!(address(storage_map_a[var_a])) == (address(arg1)));
        var_a = var_a;
        uint256 var_e = var_a;
        require(address(registry).code.length);
        (bool success, bytes memory ret0) = address(registry).Unresolved_0d2020dd(var_e); // staticcall
        var_g = var_g + (uint248(ret0.length + 0x1f));
        require(!((var_g + ret0.length) - var_g) < 0x20);
        require(var_g.length == (address(var_g.length)));
        var_a = arg0;
        uint256 var_f = address(storage_map_a[var_a]);
        require(address(var_g.length).code.length);
        (bool success, bytes memory ret0) = address(var_g.length).Unresolved_6f1e8533(var_f); // staticcall
        var_g = var_g + (uint248(ret0.length + 0x1f));
        require(!(((var_g + ret0.length) - var_g) < 0x20), "STAKING: pool is not NCP");
        require(var_g.length == var_g.length, "STAKING: pool is not NCP");
        require(var_g.length, "STAKING: pool is not NCP");
        var_a = var_a;
        uint256 var_k = var_a;
        require(address(registry).code.length);
        (bool success, bytes memory ret0) = address(registry).Unresolved_0d2020dd(var_k); // staticcall
    }
    
    /// @custom:selector    0x90263e42
    /// @custom:signature   setRewardFeeRatioRequestDelay(uint256 arg0) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function setRewardFeeRatioRequestDelay(uint256 arg0) public {
        require(msg.sender == (address(owner)), "Ownable: caller is not the owner");
        emit SetRewardFeeRatioRequestDelay(unresolved_3bfae9fe, arg0);
        unresolved_3bfae9fe = arg0;
    }
    
    /// @custom:selector    0xddd5e1b2
    /// @custom:signature   claim(uint256 arg0, address arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function claim(uint256 arg0, address arg1) public {
        require(arg1 == (address(arg1)));
        require(!(store_x == 0x02), "STAKING: EMERGENCY!");
        store_x = 0x02;
        uint256 var_a = arg0;
        require(!(bytes1(storage_map_ap[var_a] / 0x0100)), "STAKING: EMERGENCY!");
        require(!(!0x25 == arg0), "37 and 40's claim is stop for now");
        require(!(0x25 == arg0), "37 and 40's claim is stop for now");
        var_a = arg0;
        require(!(bytes1(storage_map_a[var_a])), "Removed Pool id");
        var_a = arg0;
        require(bytes1(storage_map_q[var_a]));
        require(!(bytes1(storage_map_q[var_a])) == ((storage_map_q[var_a] >> 0x01) < 0x20));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_h = var_h + (0x20 + (((0x1f + (storage_map_q[var_a] >> 0x01)) / 0x20) * 0x20));
        require(bytes1(storage_map_q[var_a]));
        require(!(bytes1(storage_map_q[var_a])) == ((storage_map_q[var_a] >> 0x01) < 0x20));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(storage_map_q[var_a]) >> 0x01);
        require(0x1f < (storage_map_q[var_a] >> 0x01));
        var_a = keccak256(var_a) + 0x01;
        require((0x20 + var_h) + (storage_map_q[var_a] >> 0x01) > (0x20 + (0x20 + var_h)));
        require(var_aq);
        require(!block.number > (var_ar));
        var_a = arg0;
        address var_as = msg.sender;
        require(address(storage_map_a[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_a[var_a]).Unresolved_41f02c3d(var_as); // staticcall
        var_h = var_h + (uint248(ret0.length + 0x1f));
        require(!((var_h + ret0.length) - var_h) < 0x20);
        require(!var_h.length);
        var_a = address(msg.sender);
        var_a = address(msg.sender);
        var_a = arg0;
        require(bytes1(storage_map_q[var_a]));
        require(!(bytes1(storage_map_q[var_a])) == ((storage_map_q[var_a] >> 0x01) < 0x20));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_h = var_h + (0x20 + (((0x1f + (storage_map_q[var_a] >> 0x01)) / 0x20) * 0x20));
        require(bytes1(storage_map_q[var_a]));
        require(!(bytes1(storage_map_q[var_a])) == ((storage_map_q[var_a] >> 0x01) < 0x20));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(storage_map_q[var_a]) >> 0x01);
        require(0x1f < (storage_map_q[var_a] >> 0x01));
        var_a = keccak256(var_a) + 0x01;
        require((0x20 + var_h) + (storage_map_q[var_a] >> 0x01) > (0x20 + (0x20 + var_h)));
        var_a = address(arg1);
        var_a = address(arg1);
        require(var_cl);
        require(var_cm);
        require(!block.number > (var_cn));
        require(!storage_map_a[var_a]);
        uint256 var_cq = 0;
        var_a = arg0;
        require(bytes1(storage_map_q[var_a]));
        require(!(bytes1(storage_map_q[var_a])) == ((storage_map_q[var_a] >> 0x01) < 0x20));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_h = var_h + (0x20 + (((0x1f + (storage_map_q[var_a] >> 0x01)) / 0x20) * 0x20));
        require(bytes1(storage_map_q[var_a]));
        require(!(bytes1(storage_map_q[var_a])) == ((storage_map_q[var_a] >> 0x01) < 0x20));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(storage_map_q[var_a]) >> 0x01);
        require(0x1f < (storage_map_q[var_a] >> 0x01));
        var_a = keccak256(var_a) + 0x01;
        require((0x20 + var_h) + (storage_map_q[var_a] >> 0x01) > (0x20 + (0x20 + var_h)));
        require(var_aq);
        require(!block.number > (var_ar));
        var_a = address(msg.sender);
        var_a = address(msg.sender);
        var_h = 0x40 + var_h;
        require(!storage_map_a[var_a] > ~(storage_map_a[var_a]));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(storage_map_a[var_a] + storage_map_a[var_a]) & (var_dx > (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff / (storage_map_a[var_a] + storage_map_a[var_a]))));
        require(0x0de0b6b3a7640000);
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(storage_map_a[var_a] + storage_map_a[var_a] * (var_dx) / 0x0de0b6b3a7640000) < (storage_map_az[var_a]));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(storage_map_ay[var_a]) > (~((storage_map_a[var_a] + storage_map_a[var_a] * (var_dx) / 0x0de0b6b3a7640000) - (storage_map_az[var_a]))));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        storage_map_ay[var_a] = (storage_map_ay[var_a]) + ((storage_map_a[var_a] + storage_map_a[var_a] * (var_dx) / 0x0de0b6b3a7640000) - (storage_map_az[var_a]));
        require(!0);
        require(!storage_map_a[var_a] > ~(var_h.length));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(storage_map_a[var_a] + var_h.length);
        require(!storage_map_a[var_a] > ~(var_h.length));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!((storage_map_a[var_a] + storage_map_a[var_a] * (var_dx) / 0x0de0b6b3a7640000) - (storage_map_az[var_a])) & (storage_map_a[var_a] > (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff / ((storage_map_a[var_a] + storage_map_a[var_a] * (var_dx) / 0x0de0b6b3a7640000) - (storage_map_az[var_a])))));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(storage_map_a[var_a] + var_h.length);
        require(!0x01);
        var_a = arg0;
        address var_dz = address(arg1);
        uint256 var_ea = storage_map_ay[var_a];
        address var_eb = address(var_ec);
        var_ed = var_ee;
        require(address(storage_map_a[var_a] / 0x01).code.length);
        (bool success, bytes memory ret0) = address(storage_map_a[var_a] / 0x01).{ value: var_cq ether }cehbdjakgfi(var_dz, var_ea, var_eb, var_ed); // call
        var_h = var_h + (uint248(ret0.length + 0x1f));
        if (!((var_h + ret0.length) - var_h) < 0x20) {
            emit Harvest(address(msg.sender), arg0, storage_map_ar[var_a]);
            require(!((var_h + ret0.length) - var_h) < 0x20);
            require(!0 < (var_ej));
        }
        var_a = arg0;
        require(address(storage_map_a[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_a[var_a]).adfepixw(); // staticcall
        var_h = var_h + (uint248(ret0.length + 0x1f));
        require(!((var_h + ret0.length) - var_h) < 0x20);
        var_a = arg0;
        require(address(storage_map_a[var_a]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_a[var_a]).{ value: var_cq ether }adfepixw(); // call
        var_h = var_h + (uint248(ret0.length + 0x1f));
        if (!((var_h + ret0.length) - var_h) < 0x20) {
            require(!((var_h + ret0.length) - var_h) < 0x20);
            require(!var_ek);
            var_a = arg0;
            storage_map_a[var_a] = (address(var_h.length)) | (uint96(storage_map_a[var_a]));
            require(!var_h.length < var_h.length);
            require(bytes1(storage_map_q[var_a]));
            var_a = keccak256(var_a) + 0x01;
            require(!(bytes1(storage_map_q[var_a])) == ((storage_map_q[var_a] >> 0x01) < 0x20));
            require(var_el);
            storage_map_q[var_a] = 0x01 + (var_el + (var_el));
            require(0x1f < (var_el));
            require(!var_el);
            require(!((0x20 + (var_cm)) + (var_em)) > (0x20 + (var_cm)));
        }
    }
    
    /// @custom:selector    0xb0d50e01
    /// @custom:signature   setUnbondTime(uint256 arg0, uint256 arg1) public
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function setUnbondTime(uint256 arg0, uint256 arg1) public {
        require(msg.sender == (address(owner)), "Ownable: caller is not the owner");
        require(arg1 < 0x01e13380, "Unbond time is too long");
        uint256 var_e = arg0;
        storage_map_cf[var_e] = arg1;
        emit SetUnbondTime(arg1);
    }
    
    /// @custom:selector    0x6366ebe3
    /// @custom:signature   Unresolved_6366ebe3(uint256 arg0, uint256 arg1, address arg2, uint256 arg3) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_6366ebe3(uint256 arg0, uint256 arg1, address arg2, uint256 arg3) public pure {
        require(arg2 == (address(arg2)));
        require(arg3 == arg3);
    }
    
    /// @custom:selector    0x4023a640
    /// @custom:signature   ncpDeposit(uint256 arg0, address arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function ncpDeposit(uint256 arg0, address arg1) public payable {
        require(arg1 == (address(arg1)));
        require(!store_x == 0x02);
        store_x = 0x02;
        var_b = 0x5374616b696e6700000000000000000000000000000000000000000000000000;
        require(address(registry).code.length);
        (bool success, bytes memory ret0) = address(registry).Unresolved_0d2020dd(var_b); // staticcall
        uint256 var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!((((var_c + ret0.length) - var_c) < 0x20)), "Only governance staking contract can call this function.");
        require(var_c.length == (address(var_c.length)), "Only governance staking contract can call this function.");
        require((address(msg.sender)) == (address(var_c.length)), "Only governance staking contract can call this function.");
        address var_i = address(arg1);
        require(storage_map_bh[var_i] == 0x25, "STAKING: 37, 40 is stoped");
        require(!(storage_map_bh[var_i] == 0x25), "STAKING: 37, 40 is stoped");
        var_i = storage_map_bh[var_i];
        require(!(bytes1(storage_map_bh[var_i])), "Removed Pool id");
        var_i = storage_map_bh[var_i];
        require(address(storage_map_bh[var_i]));
        var_i = var_i;
        address var_e = var_i;
        require(address(registry).code.length);
        (bool success, bytes memory ret0) = address(registry).Unresolved_0d2020dd(var_e); // staticcall
        var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!((var_c + ret0.length) - var_c) < 0x20);
        require(var_c.length == (address(var_c.length)));
        var_i = storage_map_bh[var_i];
        address var_f = address(storage_map_bh[var_i]);
        require(address(var_c.length).code.length);
        (bool success, bytes memory ret0) = address(var_c.length).Unresolved_6f1e8533(var_f); // staticcall
        var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!(((var_c + ret0.length) - var_c) < 0x20), "STAKING: Pool is not NCP");
        require(var_c.length == var_c.length, "STAKING: Pool is not NCP");
        require(var_c.length, "STAKING: Pool is not NCP");
        uint256 var_t = 0;
        var_i = storage_map_bh[var_i];
        require(bytes1(storage_map_bi[var_i]), "STAKING: EMERGENCY!");
        require(!(bytes1(storage_map_bi[var_i]) == ((storage_map_bi[var_i] >> 0x01) < 0x20)), "STAKING: EMERGENCY!");
        var_i = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_c = var_c + (0x20 + (((0x1f + (storage_map_bi[var_i] >> 0x01)) / 0x20) * 0x20));
        require(bytes1(storage_map_bi[var_i]), "STAKING: EMERGENCY!");
        require(!(bytes1(storage_map_bi[var_i]) == ((storage_map_bi[var_i] >> 0x01) < 0x20)), "STAKING: EMERGENCY!");
        var_i = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(storage_map_bi[var_i] >> 0x01), "STAKING: EMERGENCY!");
        require(0x1f < (storage_map_bi[var_i] >> 0x01), "STAKING: EMERGENCY!");
        var_i = keccak256(var_i) + 0x01;
        require((0x20 + var_c) + (storage_map_bi[var_i] >> 0x01) > (0x20 + (0x20 + var_c)), "STAKING: EMERGENCY!");
        require(var_av, "STAKING: EMERGENCY!");
        require(!(block.number > (var_aw)), "STAKING: EMERGENCY!");
        var_i = address(arg1);
        var_i = address(arg1);
        require(msg.sender == (address(arg1)), "STAKING: EMERGENCY!");
        require(!(0 == 0x01), "STAKING: EMERGENCY!");
        require(storage_map_bl[var_i], "STAKING: EMERGENCY!");
        require(!(var_ay), "STAKING: EMERGENCY!");
        require(!0, "STAKING: EMERGENCY!");
        require(!storage_map_bh[var_i]);
        var_i = storage_map_bh[var_i];
        require(bytes1(storage_map_bi[var_i]));
        require(!(bytes1(storage_map_bi[var_i])) == ((storage_map_bi[var_i] >> 0x01) < 0x20));
        var_i = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_c = var_c + (0x20 + (((0x1f + (storage_map_bi[var_i] >> 0x01)) / 0x20) * 0x20));
        require(bytes1(storage_map_bi[var_i]));
        require(!(bytes1(storage_map_bi[var_i])) == ((storage_map_bi[var_i] >> 0x01) < 0x20));
        var_i = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(storage_map_bi[var_i]) >> 0x01);
        require(0x1f < (storage_map_bi[var_i] >> 0x01));
        var_i = keccak256(var_i) + 0x01;
        require((0x20 + var_c) + (storage_map_bi[var_i] >> 0x01) > (0x20 + (0x20 + var_c)));
        require(var_av);
        require(!block.number > (var_aw));
        var_i = address(arg1);
        var_i = address(arg1);
        require(!storage_map_bh[var_i] > ~(storage_map_bh[var_i]));
        var_i = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(storage_map_bh[var_i] + storage_map_bh[var_i]) & (var_cl > (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff / (storage_map_bh[var_i] + storage_map_bh[var_i]))));
        require(0x0de0b6b3a7640000);
        var_i = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(storage_map_bh[var_i] + storage_map_bh[var_i] * (var_cl) / 0x0de0b6b3a7640000) < (storage_map_bv[var_i]));
        var_i = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(storage_map_bw[var_i]) > (~((storage_map_bh[var_i] + storage_map_bh[var_i] * (var_cl) / 0x0de0b6b3a7640000) - (storage_map_bv[var_i]))));
        var_i = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        storage_map_bw[var_i] = (storage_map_bw[var_i]) + ((storage_map_bh[var_i] + storage_map_bh[var_i] * (var_cl) / 0x0de0b6b3a7640000) - (storage_map_bv[var_i]));
        require(!0x01);
        require(!0);
        var_i = storage_map_bh[var_i];
        address var_cn = address(arg1);
        uint256 var_co = storage_map_bw[var_i];
        uint256 var_cp = address(var_cq);
        uint256 var_cr = var_cs;
        require(address(storage_map_bh[var_i] / 0x01).code.length);
        (bool success, bytes memory ret0) = address(storage_map_bh[var_i] / 0x01).{ value: var_t ether }cehbdjakgfi(var_cn, var_co, var_cp, var_cr); // call
        var_c = var_c + (uint248(ret0.length + 0x1f));
        if (!((var_c + ret0.length) - var_c) < 0x20) {
            emit Harvest(address(arg1), storage_map_bh[var_i], storage_map_bn[var_i]);
            require(!((var_c + ret0.length) - var_c) < 0x20);
            require(!0 < (var_cx));
        }
        require(!storage_map_bh[var_i] > ~(var_c.length));
        var_i = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(storage_map_bh[var_i] + var_c.length);
        require(!storage_map_bh[var_i] > ~(var_c.length));
        var_i = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!((storage_map_bh[var_i] + storage_map_bh[var_i] * (var_cl) / 0x0de0b6b3a7640000) - (storage_map_bv[var_i])) & (storage_map_bh[var_i] > (0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff / ((storage_map_bh[var_i] + storage_map_bh[var_i] * (var_cl) / 0x0de0b6b3a7640000) - (storage_map_bv[var_i])))));
        var_i = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(storage_map_bh[var_i] + var_c.length);
        var_i = storage_map_bh[var_i];
        require(address(storage_map_bh[var_i]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_bh[var_i]).adfepixw(); // staticcall
        var_c = var_c + (uint248(ret0.length + 0x1f));
        require(!((var_c + ret0.length) - var_c) < 0x20);
        var_i = storage_map_bh[var_i];
        require(address(storage_map_bh[var_i]).code.length);
        (bool success, bytes memory ret0) = address(storage_map_bh[var_i]).{ value: var_t ether }adfepixw(); // call
        var_c = var_c + (uint248(ret0.length + 0x1f));
        if (!((var_c + ret0.length) - var_c) < 0x20) {
            require(!((var_c + ret0.length) - var_c) < 0x20);
            require(!var_cy);
            var_i = storage_map_bh[var_i];
            storage_map_bh[var_i] = (address(var_c.length)) | (uint96(storage_map_bh[var_i]));
            require(!var_c.length < var_c.length);
            require(bytes1(storage_map_bi[var_i]));
            var_i = keccak256(var_i) + 0x01;
            require(!(bytes1(storage_map_bi[var_i])) == ((storage_map_bi[var_i] >> 0x01) < 0x20));
            require(var_cz);
            storage_map_bi[var_i] = 0x01 + (var_cz + (var_cz));
            require(0x1f < (var_cz));
            require(!var_cz);
            require(!((0x20 + (var_da)) + (var_db)) > (0x20 + (var_da)));
        }
    }
}