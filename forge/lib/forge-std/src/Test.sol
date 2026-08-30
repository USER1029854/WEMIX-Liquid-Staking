// SPDX-License-Identifier: MIT
pragma solidity ^0.8.13;
interface Vm {
    function createSelectFork(string calldata,uint256) external returns (uint256);
    function deal(address,uint256) external;
    function prank(address) external;
    function startPrank(address) external;
    function stopPrank() external;
    function warp(uint256) external;
    function roll(uint256) external;
    function label(address,string calldata) external;
    function expectRevert() external;
    function load(address,bytes32) external view returns (bytes32);
    function store(address,bytes32,bytes32) external;
}
contract Test {
    Vm constant vm = Vm(address(uint160(uint256(keccak256('hevm cheat code')))));
    function assertEq(uint a,uint b) internal { require(a==b,"assertEq"); }
    function assertEq(uint a,uint b,string memory m) internal { require(a==b,m); }
    function assertGe(uint a,uint b,string memory m) internal { require(a>=b,m); }
    function assertLe(uint a,uint b,string memory m) internal { require(a<=b,m); }
    function assertLt(uint a,uint b,string memory m) internal { require(a<b,m); }
    function assertTrue(bool c,string memory m) internal { require(c,m); }
}
