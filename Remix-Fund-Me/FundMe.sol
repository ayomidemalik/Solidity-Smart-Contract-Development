// Get funds from users
// Withdrw funds
// Set a minimum funding value in USD

// SPDX-License-Identifier: MIT

pragma solidity ^0.8.18;

import {PriceConverter} from "./PriceConverter.sol";


// creating this contract - 876,783 gas -- to bring this gas down, we can choose to use constant and immutable keywords. this makes sure that our... 
// variables cannot be changed. 
// When we use constant keyword, the variable no longer takes up storage spot. 
// constant variables have a different naming convention -- minimumUsd == MINIMUM_USD

error NotOwner();

contract FundMe {
    // To attach functions from our price converter library to all uint256
    using PriceConverter for uint256; // We attach the PriceConverter Library to all uint256, so all uint256 have access to the getConversionRate function. 

    // If we have variables that are only set one time in our codes, 

    // uint256 public myValue = 1;
    uint256 public constant MINIMUM_USD = 5e18; // how do we convert the value of USD to ETH - we use an oracle. e.g. ChainLink
    // 347 gas - constant variable 
    // 2446 gas - not constant variable 

    address[] public funders;
    mapping(address funder => uint256 amountFunded) public addressToAmountFunded; // mapping of addresses to the money they sent. We name our types in our mapping.
    // This makes it easier to read what the mapping is. 

    address public immutable i_owner; // we only set this one time. we declare it here but set it once in the constructor.

    constructor(){
        // We set up an address right away who is to be the owner of this contract. 
        i_owner = msg.sender; // owner here is the deployer of the contract. We can't set this owner globally because theres no function out there. 
    } // this is a function that is immediately called when our contract is deployed. 

    function fund() public payable {
        // Allow users to send money
        // Have a minimum amount of money they are able to send
        // How do we send ETH to this contract? -- the payable keyword allows the contract act as a wallet address (verify)
        // -- test for reverts -- myValue = myValue + 2;
        // msg.value.getConversionRate(); // msg.value gets passed into getConversionRate as the first variable, even though we didn't put anything in the parenthesis. 
        require(msg.value.getConversionRate() >= MINIMUM_USD, "Didn't send enough ETH!"); //-- the getConversionRate helps us ensure that the user sends a minimum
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
    
    function withdraw() public onlyOwner {
        // require(msg.sender == owner, "Must be Owner!"); // this validates that who ever calls the withdraw function must be the owner. 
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

    // In the getVersion() function, the price feed address is specific to the sepolia chain. 

    modifier onlyOwner(){ // we stick the "onlyOwner" in the function declaration of the function that we want to have this constraint. 
        //require(msg.sender == i_owner, "Sender is not owner!");
        if(msg.sender != i_owner) {revert NotOwner();}
        _; // this tells us that we can add whatever else we want in the function. the require is executed first because it's above. 
    }

    // receive() and fallback() special functions.
    receive() external payable {  // if anybody transacts to this contract without going through the fund function in the code, it is redirected through the fund...
    // function, i.e. if there's no data along with the transaction. 
        fund();
    }

    fallback() external payable { // if anybody transactions to this contract without going through the fund function in the code, it is redirected through the fund...
    // function whether or not data is attached to the transaction or not. 
        fund();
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

// Modifier: This allows us to create a keyword that we can put directly in the function declaration, to add some functionality quickly and easily to a function. 
// The reason why constant and immutable saves gas is because instead of storing those variables inside a storage slot, they are actually stored
// directly into the bytecode of the contract. 

// Gas Optimizations - Constant and Immutable keywords. We can also do this by updating our requires. 
// It is possible to fund this contract without ever triggering the fund function by funding the contract externally through the contract address. 

// Things we haven't learnt yet
// Enums, Events, Try-Catch, Function Selectors, abi.encode/decode, hashing, Yul/Assumbly