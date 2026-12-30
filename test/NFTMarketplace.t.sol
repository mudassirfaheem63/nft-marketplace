// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Test} from "forge-std/Test.sol";
import {ClassToken} from "../src/ClassToken.sol";
import {ClassNFT} from "../src/ClassNFT.sol";
import {NFTMarketplace} from "../src/NFTMarketplace.sol";

contract NFTMarketplaceTest is Test {
    ClassToken public token;
    ClassNFT public nft;
    NFTMarketplace public marketplace;
    address public creator = makeAddr("creator");
    address public alice = makeAddr("alice");

    function setUp() public {
        token = new ClassToken();
        nft = new ClassNFT();
        marketplace = new NFTMarketplace(address(token), address(nft));
        nft.transferOwnership(address(marketplace));
        token.transfer(creator, token.INITIAL_SUPPLY());
    }

    function test_TokenSupplyGoesToDeployer() public view {
        assertEq(token.name(), "Class Token");
        assertEq(token.symbol(), "CTK");
        assertEq(token.decimals(), 18);
        assertEq(token.balanceOf(creator), token.INITIAL_SUPPLY());
    }

    function test_MarketplaceIsNFTOwner() public view {
        assertEq(nft.owner(), address(marketplace));
        assertEq(marketplace.owner(), address(this));
    }

    function test_BuyNFTWithToken() public {
        vm.startPrank(creator);
        token.approve(address(marketplace), 5 * 10 ** 18);
        uint256 tokenId = marketplace.buyNFT();
        vm.stopPrank();

        assertEq(tokenId, 1);
        assertEq(nft.ownerOf(tokenId), creator);
        assertEq(token.balanceOf(address(marketplace)), 5 * 10 ** 18);
    }

    function test_BuyNFTWithoutApproveReverts() public {
        vm.prank(creator);
        vm.expectRevert();
        marketplace.buyNFT();
    }

    function test_OnlyMarketplaceCanMint() public {
        vm.expectRevert();
        nft.mint(creator);
    }

    function test_NFTIsTransferableERC721() public {
        vm.startPrank(creator);
        token.approve(address(marketplace), 5 * 10 ** 18);
        uint256 tokenId = marketplace.buyNFT();
        nft.transferFrom(creator, alice, tokenId);
        vm.stopPrank();

        assertEq(nft.ownerOf(tokenId), alice);
        assertEq(nft.balanceOf(alice), 1);
    }

    function test_SecondBuyGetsNextTokenId() public {
        vm.startPrank(creator);
        token.approve(address(marketplace), 10 * 10 ** 18);
        uint256 firstId = marketplace.buyNFT();
        uint256 secondId = marketplace.buyNFT();
        vm.stopPrank();

        assertEq(firstId, 1);
        assertEq(secondId, 2);
        assertEq(token.balanceOf(address(marketplace)), 10 * 10 ** 18);
    }

    function test_OwnerWithdrawsMarketplaceTokens() public {
        vm.startPrank(creator);
        token.approve(address(marketplace), 5 * 10 ** 18);
        marketplace.buyNFT();
        vm.stopPrank();
        uint256 beforeBalance = token.balanceOf(address(this));
        marketplace.withdrawTokens();

        assertEq(token.balanceOf(address(marketplace)), 0);
        assertEq(token.balanceOf(address(this)), beforeBalance + 5 * 10 ** 18);
    }

    function test_NonOwnerCannotWithdraw() public {
        vm.prank(alice);
        vm.expectRevert();
        marketplace.withdrawTokens();
    }
}
