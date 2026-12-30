// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {ERC721} from "@openzeppelin/contracts/token/ERC721/ERC721.sol";
import {Ownable} from "@openzeppelin/contracts/access/Ownable.sol";

/// @title ClassNFT
/// @notice OpenZeppelin ERC721 par bani NFT collection.
///         Sirf owner (marketplace) mint kar sakta hai.
contract ClassNFT is ERC721, Ownable {
    uint256 private _nextTokenId = 1;

    constructor() ERC721("Class NFT", "CNFT") Ownable(msg.sender) {}

    function mint(address to) external onlyOwner returns (uint256 tokenId) {
        tokenId = _nextTokenId++;
        _safeMint(to, tokenId);
    }
}
