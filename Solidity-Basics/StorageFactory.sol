// SPDX-License-Identifier: MIT

// Contracts can deploy other contracts. 
// The ability that enables smart contracts interact with one another is called Composability. 

pragma solidity ^0.8.18;

// contract SimpleStorage {
//     uint256 myFavoriteNumber; 

//     struct Person{ 
//         uint256 favoriteNumber;
//         string name;
//     }

//     Person[] public listOfPeople; 
//     mapping(string => uint256) public nameToFavoriteNumber; // a dictionary where every name or string maps to a number

//     function store(uint256 _favoriteNumber) public {
//         myFavoriteNumber = _favoriteNumber; 
//     } 

//     function retrieve() public view returns(uint256){ 
//         return myFavoriteNumber; 
//     } 

//     function addPerson(string memory _name, uint256 _favoriteNumber) public {
//         listOfPeople.push(Person(_favoriteNumber, _name));
//         nameToFavoriteNumber[_name] = _favoriteNumber; // much quicker way to access people's favorite number via their name.
//     }
// }

// we can do the below instead
// import "./Simple.sol"; // this import is the exact same as having the contract above in the same code. we would like to use named imports though. 

import {SimpleStorage} from "./Simple.sol"; // this is called a named import. this is useful in case we have more contracts in the same .sol file.

contract StorageFactory{ // lets think of this as a manager for other contracts

    // uint256 public favoriteNumber
    // type visibility name
    SimpleStorage[] public listOfSimpleStorageContracts; // this is a running list of all of our SimpleStorage contracts. 

    // this contract is meant to deploy the contract called "Simple"
    function createSimpleContract() public {
        SimpleStorage newSimpleStorageContract = new SimpleStorage(); // this tells StorageFactory to deploy the SimpleStorage contract. 
        listOfSimpleStorageContracts.push(newSimpleStorageContract);
    }

    function sfStore(uint256 _simpleStorageIndex, uint256 _newSimpleStorageNumber) public { // we use sfstore to store a new number on one of those SimpleStorage contracts using the index in our array via the address and the ABI
        // In order to interact with a contact in the sense of calling a function in the contact, we would need an Address of the contract(s) and an ABI
        // ABI stands for Application Binary Interface -- this will tell our code how exactly it can interact with another contract. The ABI is 
        // automatically known by the compiler. 
        SimpleStorage mySimpleStorage = listOfSimpleStorageContracts[_simpleStorageIndex];
        mySimpleStorage.store(_newSimpleStorageNumber);
    }

    function sfGet(uint256 _simpleStorageIndex) public view returns(uint256){ // this is used to read back the value stored. 
        // SimpleStorage mySimpleStorage = listOfSimpleStorageContracts[_simpleStorageIndex];
        // return mySimpleStorage.retrieve();

        // the above two lines of come commented is the same as 
        return listOfSimpleStorageContracts[_simpleStorageIndex].retrieve();
    }
}


// NOTES
// adding ``` and ``` tells AI that the thing in the delimiters is code. 