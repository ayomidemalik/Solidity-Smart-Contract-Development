// SPDX-License-Identifier: MIT

pragma solidity ^0.8.18;

import {SimpleStorage} from "./Simple.sol";

contract AddFiveStorage is SimpleStorage{
    // override
    // two keywords -- virtual override
    function store(uint256 _newNumber) public override {
        myFavoriteNumber = _newNumber + 5;
    } // we need to tell solidity that it needs to override the store function in SimpleStorage contract
    // in order to override a function, the original function has to have the virtual keyword in its definition and the new function which overrides it
    // must have the override keyword in its definition. any function that doesn't have the virtual keyword in its definition is not overrideable
} // for inheritance purposes, this can be a child contract to our SimpleStorage contract
// the AddFiveStorage is going to inherit everything from SimpleStorage.