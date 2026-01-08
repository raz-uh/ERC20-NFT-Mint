// SPDX-License-Identifier: MIT
pragma solidity ^0.8.29;

import {Script} from "forge-std/Script.sol";
import {console} from "forge-std/console.sol";
import {IERC20} from "@openzeppelin/contracts/token/ERC20/IERC20.sol";
import {SecureTokenNFT} from "../src/NFTMint.sol";

contract MintNFT is Script {
    function run() external {
        // Assume these are set via environment or modify as needed
        address nftAddress = vm.envAddress("NFT_ADDRESS");
        address tokenAddress = vm.envAddress("TOKEN_ADDRESS");
        uint256 mintPrice = vm.envUint("MINT_PRICE");

        vm.startBroadcast();

        IERC20 token = IERC20(tokenAddress);
        SecureTokenNFT nft = SecureTokenNFT(nftAddress);

        // Approve the NFT contract to spend tokens
        token.approve(nftAddress, mintPrice);

        // Mint NFT
        nft.mint();

        vm.stopBroadcast();

        console.log("NFT minted successfully. Token ID:", nft.balanceOf(msg.sender) - 1);
    }
}