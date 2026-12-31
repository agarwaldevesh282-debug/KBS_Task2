// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract PersonalSavingsBank {
    address public owner;

    constructor() {
        owner = msg.sender;
    }

    // Anyone can send ETH to this contract
    function deposit() external payable {
        require(msg.value > 0, "Must send more than 0 ETH");
    }

    // Returns the contract's current balance in wei (1 ETH = 10^18 wei)
    function getBalance() external view returns (uint) {
        return address(this).balance;
    }

    // Only the deployer can withdraw, up to the available contract balance
    function withdraw(uint amount) external {
        require(msg.sender == owner, "Only owner can withdraw");
        require(amount <= address(this).balance, "Insufficient balance");

        (bool success, ) = payable(owner).call{value: amount}("");
        require(success, "Transfer failed");
    }
}