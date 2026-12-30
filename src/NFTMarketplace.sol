// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {IERC20} from "@openzeppelin/contracts/token/ERC20/IERC20.sol";
import {SafeERC20} from "@openzeppelin/contracts/token/ERC20/utils/SafeERC20.sol";
import {Ownable} from "@openzeppelin/contracts/access/Ownable.sol";
import {ReentrancyGuard} from "@openzeppelin/contracts/utils/ReentrancyGuard.sol";
import {ClassNFT} from "./ClassNFT.sol";

/// @title NFTMarketplace
/// @notice 5 Class Token de kar 1 NFT kharido. Jama token owner nikaal sakta hai.
contract NFTMarketplace is Ownable, ReentrancyGuard {
    using SafeERC20 for IERC20;

    IERC20 public immutable token;
    ClassNFT public immutable nft;
    uint256 public constant PRICE = 5 * 10 ** 18;

    event NFTPurchased(address indexed buyer, uint256 indexed tokenId, uint256 pricePaid);
    event TokensWithdrawn(address indexed owner, uint256 amount);

    constructor(address tokenAddress, address nftAddress) Ownable(msg.sender) {
        token = IERC20(tokenAddress);
        nft = ClassNFT(nftAddress);
    }

    function buyNFT() external nonReentrant returns (uint256 tokenId) {
        token.safeTransferFrom(msg.sender, address(this), PRICE);
        tokenId = nft.mint(msg.sender);
        emit NFTPurchased(msg.sender, tokenId, PRICE);
    }

    function withdrawTokens() external onlyOwner {
        uint256 amount = token.balanceOf(address(this));
        token.safeTransfer(owner(), amount);
        emit TokensWithdrawn(owner(), amount);
    }
}
