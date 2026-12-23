// SPDX-License-Identifier: MIT
pragma solidity ^0.6.0; // We do this cause SafeMath isn't used in contracts anymore, and it's better to practice with versions before Solidity version 0.8

contract SafeMathTester{

    uint8 public bigNumber = 255; // the maximum size of a uint8 is 255

    function add() public {
        bigNumber = bigNumber + 1;
    }
}

// NOTE
// If the version was switched to 0.8, it would compile and bigNumber function would run, but if we add, the contract would fail, and we would still get 255. 
// This is cause version 0.8 is a checked version. If we want it unchecked we would use the version below: 

// ```
// pragma solidity ^0.8.0
// contract SafeMathTester{

//     uint8 public bigNumber = 255; // the maximum size of a uint8 is 255

//     function add() public {
//         unchecked {bigNumber = bigNumber + 1;}
//     }
// ```

// Unchecked keyword makes our code a little bit more gas efficient. If we're 100% sure our code would never reach the top or bottom limits, we can use this. 