// Get funds from users
// Withdrw funds
// Set a minimum funding value in USD

// SPDX-License-Identifier: MIT

pragma solidity ^0.8.18;

import {PriceConverter} from "./PriceConverter.sol";

contract FundMe  {
    // To attach functions from our price converter library to all uint256
    using PriceConverter for uint256; // We attach the PriceConverter Library to all uint256, so all uint256 have access to the getConversionRate function. 

    // uint256 public myValue = 1;
    uint256 public minimumUsd = 5e18; // how do we convert the value of USD to ETH - we use an oracle. e.g. ChainLink

    address[] public funders;
    mapping(address funder => uint256 amountFunded) public addressToAmountFunded; // mapping of addresses to the money they sent. We name our types in our mapping.
    // This makes it easier to read what the mapping is. 

    function fund() public payable {
        // Allow users to send money
        // Have a minimum amount of money they are able to send
        // How do we send ETH to this contract? -- the payable keyword allows the contract act as a wallet address (verify)
        // -- test for reverts -- myValue = myValue + 2;
        // msg.value.getConversionRate(); // msg.value gets passed into getConversionRate as the first variable, even though we didn't put anything in the parenthesis. 
        require(msg.value.getConversionRate() >= minimumUsd, "Didn't send enough ETH!"); //-- the getConversionRate helps us ensure that the user sends a minimum
        // of five dollars -- //
        // this allows us access the value amount of the transaction. this is the number of wei sent with the message. 
        // The require section above ensures there's a minimum amount of money that can be sent during a transaction. 1e18 = 1 ETH

        // What is a revert?
        // Undo any actions that have been done, and send the remaining gas back.
        // If you send a failed transaction, you will spend gas. if you get a revert, the remaining gas after the reverted section gets sent back. 

        // We want to keep track of the users that send us money in this contract. 
        funders.push(msg.sender); // msg.sender is basically the account that sent the transaction. 
        addressToAmountFunded[msg.sender] = addressToAmountFunded[msg.sender] + msg.value; // easy way to track what people send money and how much they sent. 
    }
    
    function withdraw() public {
        // for loop
        // [1, 2, 3, 4] -- elements
        //  0, 1, 2, 3  -- indexes
        for(uint256 funderIndex = 0; funderIndex < funders.length; funderIndex++) {
            address funder = funders[funderIndex];
            addressToAmountFunded[funder] = 0;
        }
        // To reset the array.
        funders = new address[](0);
        // Withdraw the funds.
        // -- Three Methods --
        // Transfer (max 2300 gas, throws error if fails)
        // Send (max 2300 gas, returns bool if fails)
        // Call (forward all gas or set gas -- no capped gas --, returns bool)

        // Below is for Transfer
        // msg.sender = address
        // payable(msg.sender) = payable address
        // payable(msg.sender).transfer(address(this).balance); // "this" keyword refers to the whole contract. this specific contract.
        // in the above, we wrap the address that we want to send it in, in the payable keyword
        // Transfer automatically reverts if the transfer fails. 

        // Below is for send
        // bool sendSuccess = payable(msg.sender).send(address(this).balance);
        // require(sendSuccess, "Send Failed"); // Send will only revert the transaction is we add this require line here. 

        // Below is for call -- this is a low level command. We can use it to call virtually any function in ethereum without necessarily needing the ABI. 
        (bool callSuccess, /*bytes memory dataReturned*/) = payable(msg.sender).call{value: address(this).balance}(""); // call looks similar to send. The call parenthesis is where we put any function information...
        // we want to call on another contact. This call function returns two variables - a bool and bytes. If the function returns some data or value, it is saved in dataReturned...
        // else if function is successful or not, callSuccess is either true or false. NB: bytes functions are arrays so they have to have memory keyword in front of them. 
        require(callSuccess, "Call failed");

        // using call is recommeded. 

    }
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
// No network of ChainLink nodes watches the JavaScript VM so they chose to use Injected Web3

// ChainLink VRF - ChainLink Verifiable Randomness Function - Provides Verifiable Randomness
// ChainLink Keepers - Decentralized event driven execution. (Renamed to ChainLink Automation). On every block, the keepers check the registry
// for eligible upkeeps. Eligible upkeeps emit a payload to pass into the perform transaction. The keeper submits a peform transaction with the data. 

// In order for a function to receive native blockchain token, we need to mark that function as payable. If you want to force a transaction to do something
// and you want it to fail if it wasn't done, we can use a require statement. 
// To get the value sent with the transaction we use "msg.value;"

// Globally Available Units in Solidity - msg.sender and msg.value
// msg.sender -- this is the sender of the message
// msg.value -- this is the number of wei sent with the message. 

// Libraries are similar to contracts, but you can't declare any state variable and you can't send ether. 