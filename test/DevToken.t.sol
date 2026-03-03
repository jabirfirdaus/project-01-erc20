// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import "forge-std/Test.sol";
import "../src/DevToken.sol";

contract DevTokenTest is Test {
    
    DevToken public token;
    address public owner;
    address public user1;
    address public user2;

    function setUp() public {
        owner = makeAddr("owner");
        user1 = makeAddr("user1");
        user2 = makeAddr("user2");

        vm.prank(owner);
        token = new DevToken(owner);
    }

    // ✅ Test 1: Inisialisasi benar
    function test_Initialization() public view {
        assertEq(token.name(), "DevToken");
        assertEq(token.symbol(), "DVT");
        assertEq(token.totalSupply(), 0);
        assertEq(token.owner(), owner);
        assertEq(token.MAX_SUPPLY(), 1_000_000 * 10 ** 18);
    }

    // ✅ Test 2: Owner bisa mint token
    function test_MintByOwner() public {
        uint256 amount = 1000 * 10 ** 18;
        
        vm.prank(owner);
        token.mint(user1, amount);
        
        assertEq(token.balanceOf(user1), amount);
        assertEq(token.totalSupply(), amount);
    }

    // ✅ Test 3: Non-owner tidak bisa mint
    function test_RevertWhen_MintByNonOwner() public {
        vm.prank(user1);
        vm.expectRevert();
        token.mint(user1, 1000 * 10 ** 18);
    }

    // ✅ Test 4: Tidak bisa mint melebihi MAX_SUPPLY
    function test_RevertWhen_MintExceedsMaxSupply() public {
        uint256 tooMuch = 1_000_001 * 10 ** 18;
        
        vm.prank(owner);
        vm.expectRevert();
        token.mint(user1, tooMuch);
    }

    // ✅ Test 5: User bisa burn token miliknya
    function test_BurnOwnTokens() public {
        uint256 mintAmount = 1000 * 10 ** 18;
        uint256 burnAmount = 400 * 10 ** 18;
        
        vm.prank(owner);
        token.mint(user1, mintAmount);
        
        vm.prank(user1);
        token.burn(burnAmount);
        
        assertEq(token.balanceOf(user1), mintAmount - burnAmount);
        assertEq(token.totalSupply(), mintAmount - burnAmount);
    }

    // ✅ Test 6: Mint dengan amount 0 harus revert
    function test_RevertWhen_MintZeroAmount() public {
        vm.prank(owner);
        vm.expectRevert(DevToken.ZeroAmount.selector);
        token.mint(user1, 0);
    }

    // ✅ Test 7: remainingSupply akurat
    function test_RemainingSupply() public {
        uint256 mintAmount = 100_000 * 10 ** 18;
        
        vm.prank(owner);
        token.mint(user1, mintAmount);
        
        assertEq(
            token.remainingSupply(), 
            token.MAX_SUPPLY() - mintAmount
        );
    }
}