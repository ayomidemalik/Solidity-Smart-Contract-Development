// Get funds from users
// Withdrw funds
// Set a minimum funding value in USD

// SPDX-License-Identifier: MIT

pragma solidity ^0.8.18;

contract FundMe  {

    // uint256 public myValue = 1;
    uint256 public minimumUsd = 5; // how do we convert the value of USD to ETH - we use an oracle. e.g. ChainLink

    function fund() public payable {
        // Allow users to send money
        // Have a minimum amount of money they are able to send
        // How do we send ETH to this contract? -- the payable keyword allows the contract act as a wallet address (verify)
        // -- test for reverts -- myValue = myValue + 2;
        require(msg.value >= minimumUsd, "Didn't send enough ETH!"); //this allows us access the value amount of the transaction. this is the number of wei sent with the message. 
        // The require section above ensures there's a minimum amount of money that can be sent during a transaction. 1e18 = 1 ETH

        // What is a revert?
        // Undo any actions that have been done, and send the remaining gas back.
        // If you send a failed transaction, you will spend gas. if you get a revert, the remaining gas after the reverted section gets sent back. 
    }
    
    //function withdraw() public {}
}



// NOTES;
// Blockchains are deterministic systems and do not interact with anything outside the chain themselves. 
// Smart Contract COnnectivity Problem = Oracle Problem
// Blockchain Oracle is any device that interacts with the off chain world to provide external data or computations to smart contracts. 
// Centralized Oracles introduce a point of failure