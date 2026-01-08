// SPDX-License-Identifier: MIT
pragma solidity ^0.8.29;

import {Script} from "forge-std/Script.sol";
import {console} from "forge-std/console.sol";
import {ERC20Mock} from "@openzeppelin/contracts/mocks/token/ERC20Mock.sol";
import {SecureTokenNFT} from "../src/NFTMint.sol";

contract DeployNFT is Script {
    function run() external {
        vm.startBroadcast();

        // Deploy mock ERC20 for demo purposes
        ERC20Mock token = new ERC20Mock();
        uint256 mintPrice = 100 ether; // Example price

        // Mint tokens to deployer for testing
        token.mint(msg.sender, 1000 ether);

        // Deploy NFT contract
        SecureTokenNFT nft = new SecureTokenNFT(address(token), mintPrice);

        vm.stopBroadcast();

        // Log addresses
        console.log("ERC20Mock deployed at:", address(token));
        console.log("SecureTokenNFT deployed at:", address(nft));
        console.log("Mint price:", mintPrice);
    }
}