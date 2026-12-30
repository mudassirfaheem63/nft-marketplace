// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Script} from "forge-std/Script.sol";
import {console2} from "forge-std/console2.sol";
import {ClassToken} from "../src/ClassToken.sol";
import {ClassNFT} from "../src/ClassNFT.sol";
import {NFTMarketplace} from "../src/NFTMarketplace.sol";

contract DeployNFTMarketplace is Script {
    function run() external returns (address token, address nft, address marketplace) {
        uint256 deployerPrivateKey = uint256(vm.envBytes32("PRIVATE_KEY"));

        vm.startBroadcast(deployerPrivateKey);

        ClassToken classToken = new ClassToken();
        ClassNFT classNft = new ClassNFT();
        NFTMarketplace market = new NFTMarketplace(address(classToken), address(classNft));
        // Marketplace ko NFT mint karne ka haq do.
        classNft.transferOwnership(address(market));

        vm.stopBroadcast();

        token = address(classToken);
        nft = address(classNft);
        marketplace = address(market);
        console2.log("TOKEN_ADDRESS=%s", token);
        console2.log("NFT_ADDRESS=%s", nft);
        console2.log("MARKETPLACE_ADDRESS=%s", marketplace);
    }
}
