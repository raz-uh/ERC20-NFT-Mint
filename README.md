# ERC20 NFT Mint

A Solidity project built with Foundry that implements a classic ERC721 NFT contract where minting requires payment in a specific ERC20 token.

## Description

This project fulfills the requirement: "Purchase NFT with ERC20 tokens. Build a classic NFT that can only be minted by paying with a particular ERC20 token."

The [`SecureTokenNFT`](src/NFTMint.sol) contract inherits from OpenZeppelin's ERC721 and enforces that NFTs can only be minted upon successful transfer of a specified amount of a particular ERC20 token from the minter to the contract.

## Features

- ERC20 compliant NFT
- Minting restricted to payment in a specific ERC20 token
- Owner can withdraw accumulated tokens
- Reentrancy protection
- SafeERC20 for compatibility with various ERC20 implementations
- Comprehensive unit tests

## Setup

Install dependencies:

```bash
forge install
```

## Testing

Run the test suite:

```bash
forge test
```

## Deployment

Deploy the contracts using the provided script:

```bash
forge script script/DeployNFT.s.sol --rpc-url <rpc_url> --private-key <private_key> --broadcast
```

This deploys a mock ERC20 token and the NFT contract for testing purposes. For production, modify the script to use an existing ERC20 address.

## Minting

To mint an NFT, use the mint script:

```bash
NFT_ADDRESS=<nft_address> TOKEN_ADDRESS=<token_address> MINT_PRICE=<price> forge script script/MintNFT.s.sol --rpc-url <rpc_url> --private-key <private_key> --broadcast
```

Ensure the caller has sufficient tokens and has approved the NFT contract.

## Built With

- [Foundry](https://book.getfoundry.sh/) - Ethereum development toolkit
- [OpenZeppelin Contracts](https://openzeppelin.com/contracts/) - Secure smart contract library

## License

This project is licensed under the MIT License.
