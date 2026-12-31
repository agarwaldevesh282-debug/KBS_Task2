## Overview

This contract allows any Ethereum address to deposit ETH into the bank, while restricting withdrawals strictly to the wallet address that deployed the contract.


## Contract Breakdown

### State Variables
* **`address public owner`**: Permanently stores the deployer's wallet address. 

### Functions
* **`constructor()`**: Runs once on deployment and assigns `owner = msg.sender`.
* **`deposit() external payable`**: Accepts ETH deposits from any address. Includes a `require(msg.value > 0, ...)` guard to reject zero-value calls. Incoming ETH is automatically added to the contract's balance.
* **`getBalance() external view returns (uint)`**: Returns the contract's current ETH balance in **wei** (`1 ETH = 10^18 wei`) using `address(this).balance`. 
* **`withdraw(uint amount) external`**: Transfers `amount` (in wei) from the contract to the `owner`.
  * **Access Control:** Reverts if `msg.sender != owner`.
  * **Overdraft Protection:** Reverts if `amount > address(this).balance`.
  * **Safe Transfer Pattern:** Uses low-level `.call{value: amount}("")` and verifies the returned boolean with `require(success, ...)` rather than `.transfer()` 