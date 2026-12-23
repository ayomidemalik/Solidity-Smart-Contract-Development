// SPDX-License-Identifier: MIT

pragma solidity ^0.8.18;

contract FallbackExample {
    uint256 public result;

    receive() external payable { // we dont have to add the function keyword for this since solidity already knows receive is a special function. 
        result = 1;
    } // whenever we send ETH or make a transaction to this contract, as long as theres no data associated with the transaction, this receive function gets triggered.
    // Any incoming funds trigger the receive() special function whether through a fund function defined in the code of if directly from an EOA through...
    // the contract's address.  
    // NOTE -- receive() special function is only triggered if the calldata section is blank. 
    // Fallback function is just like receive function, but it can work even if data is sent along with the transaction. 

    fallback() external payable {  // no need to start with "function" keyword. Similar to constructor function as well. 
        result = 2;
    }
}