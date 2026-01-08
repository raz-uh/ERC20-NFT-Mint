// SPDX-License-Identifier: MIT
pragma solidity ^0.8.29;

import "@openzeppelin/contracts/token/ERC721/ERC721.sol";
import "@openzeppelin/contracts/token/ERC20/IERC20.sol";
import "@openzeppelin/contracts/token/ERC20/utils/SafeERC20.sol"; 
import "@openzeppelin/contracts/utils/ReentrancyGuard.sol";     
import "@openzeppelin/contracts/access/Ownable.sol";

contract SecureTokenNFT is ERC721, Ownable, ReentrancyGuard {
    using SafeERC20 for IERC20;

    IERC20 public immutable paymentToken;
    uint256 public immutable mintPrice;
    uint256 private _nextTokenId;

    constructor(address _token, uint256 _price) ERC721("SecureNFT", "SNFT") Ownable(msg.sender) {
        paymentToken = IERC20(_token);
        mintPrice = _price;
    }

    function mint() external nonReentrant {
        uint256 balanceBefore = paymentToken.balanceOf(address(this));
        
        // Use safeTransferFrom to handle non-standard ERC20s (like USDT)
        paymentToken.safeTransferFrom(msg.sender, address(this), mintPrice);
        
        // Fix #1: Verify exact amount received (protects against tax tokens)
        uint256 balanceAfter = paymentToken.balanceOf(address(this));
        require(balanceAfter - balanceBefore >= mintPrice, "Insufficient tokens received");

        uint256 tokenId = _nextTokenId++;
        _safeMint(msg.sender, tokenId);
    }

    function withdraw() external onlyOwner {
        uint256 balance = paymentToken.balanceOf(address(this));
        paymentToken.safeTransfer(owner(), balance);
    }
}