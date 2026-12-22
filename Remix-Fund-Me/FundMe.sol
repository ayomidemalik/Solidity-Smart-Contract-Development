// Get funds from users
// Withdrw funds
// Set a minimum funding value in USD

// SPDX-License-Identifier: MIT

pragma solidity ^0.8.18;

import {AggregatorV3Interface} from "@chainlink/contracts/src/v0.8/shared/interfaces/AggregatorV3Interface.sol"; //@chainlink/contract is an npm package and remix 
// automatically knows that. 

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

    function getPrice() public view returns(uint256){
        // We need address and ABI to interact with a different contract. 
        // Address 0x694AA1769357215DE4FAC081bf1f309aDC325306 -- this was gotten from chain link price feed sepolia testnet
        // ABI -- this a list of functions that are callable on a contract. ABI itself does not need to include any of the logic. 
        // ABI. Most people get the ABI code and put the address wrapped inside the ABI function they create since the ABI already has existing functions. 
        //An interfact contract defines a set of functions that must be implemented by another contract. It serves as a way to interact with the contract
        // at the given address by providing common interface. 
        AggregatorV3Interface priceFeed = AggregatorV3Interface(0x694AA1769357215DE4FAC081bf1f309aDC325306);
        (,int256 price,,,) = priceFeed.latestRoundData();
        // price here represents price of ETH in terms of USD
        return uint256(price * 1e10); // i think we multiplied here by ten raised to the power of 10 because when we get the data in chainlink, it gives us in 8
        // decimal places while Wei is techinically times ten raised to 18, so to match the decimal places, typecast the price to uint, while multiplying the
        // price by 1e10 to ensure the price comes back in 8 decimal places, which matches what we get from ChainLink data feed. 
    }

    function getConversionRate() public {}
    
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
// No network of ChainLink nodes watches the JavaScript VM so they chose to use Injected Web3

// ChainLink VRF - ChainLink Verifiable Randomness Function - Provides Verifiable Randomness
// ChainLink Keepers - Decentralized event driven execution. (Renamed to ChainLink Automation). On every block, the keepers check the registry
// for eligible upkeeps. Eligible upkeeps emit a payload to pass into the perform transaction. The keeper submits a peform transaction with the data. 

// In order for a function to receive native blockchain token, we need to mark that function as payable. If you want to force a transaction to do something
// and you want it to fail if it wasn't done, we can use a require statement. 
// To get the value sent with the transaction we use "msg.value;"