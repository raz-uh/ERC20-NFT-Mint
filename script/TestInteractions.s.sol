// SPDX-License-Identifier: MIT
pragma solidity ^0.8.29;

import {Script} from "forge-std/Script.sol";
import {console} from "forge-std/console.sol";
import {ERC20Mock} from "@openzeppelin/contracts/mocks/token/ERC20Mock.sol";
import {SecureTokenNFT} from "../src/NFTMint.sol";

contract TestInteractions is Script {
    function run() external {
        vm.startBroadcast();

        // Deploy mock ERC20
        ERC20Mock token = new ERC20Mock();
        uint256 mintPrice = 10 ether;

        // Deploy NFT
        SecureTokenNFT nft = new SecureTokenNFT(address(token), mintPrice);

        // Mint tokens to deployer/user
        token.mint(msg.sender, 100 ether);

        // Approve and mint
        token.approve(address(nft), mintPrice);
        nft.mint();

        // Withdraw as owner
        nft.withdraw();

        vm.stopBroadcast();

        // Log results
        console.log("Deployment and interactions completed.");
        console.log("NFT balance of user:", nft.balanceOf(msg.sender));
        console.log("Token balance of deployer:", token.balanceOf(msg.sender));
    }
}