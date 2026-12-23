// SPDX-License-Identifier: MIT

pragma solidity ^0.8.18;

import {AggregatorV3Interface} from "@chainlink/contracts/src/v0.8/shared/interfaces/AggregatorV3Interface.sol"; //@chainlink/contract is an npm package and remix 

// Since this is a library, instead of typing contract, we type library. The visibility has to be internal for libraries. 
library PriceConverter{
    function getPrice() internal view returns(uint256){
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

    function getConversionRate(uint256 ethAmount) internal view returns(uint256) {
        // Lets say we want to get the price of 1 ETH
        // Lets say price of one ETH is $2000 which is 2000_000000000000000000
        uint256 ethPrice = getPrice();
        // (2000_000000000000000000 * 1_000000000000000000) / 1e18
        // $2000 = 1ETH = 1_000000000000000000 Wei
        uint256 ethAmountInUsd = (ethPrice * ethAmount) / 1e18;
        return ethAmountInUsd;
    } // we convert our msg.value in terms of dollars. 

    function getVersion() internal view returns (uint256) {
        return AggregatorV3Interface(0x694AA1769357215DE4FAC081bf1f309aDC325306).version();
    }
}