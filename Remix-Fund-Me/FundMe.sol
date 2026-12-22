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
// Centralized Oracles re-introduce a point of failure
// Hybrid Smart Contracts are a combination of on chain and off chain data.
// Instead of nodes calling APIs at different times, we use DONs

// -- ChainLink Data Feeds - A network of chainlink nodes gets data from different exchanges and data providers and brings that data through
// a network of decentralized chainlink nodes, the chainlink nodes use a medium to figure out what the actual price of the asset is, and 
// delivers that in a single transaction to a reference contract, or a price fee contract or a data contract on chain, that other smart
// contracts can use. And then the smart contracts use that pricing information to power their DeFi Applications. 

// Oracle gas also exists. 
// Reputation is very important as a ChainLink node operator. 