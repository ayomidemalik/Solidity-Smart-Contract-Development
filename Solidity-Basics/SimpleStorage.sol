// SPDX-License-Identifier: MIT. -- This is not required by 
// the compiler. Makes things easier from a legal perspective
pragma solidity ^0.8.18; // stating our version. the arrow
// hat tells us that we can work with versions 0.8.18 or
// higher. without the arrow hat, only 0.8.18 would work 
// with this code. if we want the solidity version between
// a range, we can do >= 0.8.18 < 0.9.0, which means greater than 
// or equal to version 0.8.18, but less than 0.9.0. Any 
// versions between those two would work. 

// Compiling our code means taking our code from human readable 
// code to computer readable code (bytecode)

// contract here is a class
contract SimpleStorage {
    // Basic Types: boolean - T/F, uint - unsigned integer +wholenumber, int - signed +-wholenumber
    // , address - like a wallet address, bytes
    // bool hasFavoriteNumber = false; // this is either true or false
    uint256 myFavoriteNumber; // this is a state or storage variable 
    // -- the visibility of this variable is defaulted to INTERNAL we can specify the size of ints and uints. e.g. uint256 has 256 bits
    // uint is basically the same as uint256 by default. solidity is statically typed.
    // int256 secondFavoriteNumber = 88;
    // string secondFavoriteNumberInText = "88"; // string is text that represents words. strings are 
    // // in between quotations marks. 
    // int256 favoriteInt = -88;
    // address myAddress = 0xEf535d09Bfc7Ad6cd44edcbFDCe179Ad50b39EDD;
    // bytes32 favoriteBytes32 = "cat"; // strings are basically bytes objects for text. bytes and bytes32 
    // are not of the same type. The largest bytes is bytes32. there's no bytes64

    // uint256 favoriteNumber; -- when this is compiled, it defaults favoriteNumber to 0
    // Basic Solidity Functions -- Functions or methods are a subsection of code that when called
    // would execute a very specific small piece of our entire codebase. 

    // uint256[] listOfFavoriteNumbers; // this is a list or array of numbers
    //   0. 1. 2.
    // [ 0, 1, 2]

    struct Person{ // this is also indexed like a list or an array. the first 
    // item is indexed zero and the second is indexed one and it continues in such manner
        uint256 favoriteNumber;
        string name;
    }

    // this is known as a dynamic array because nothing is in the square bracket. [] <- if we put something in the square bracket,
    // it becomes a static array. 

    Person[] public listOfPeople; // if nothing is specified here, it defaults to an empty list. 
    // when we create an array and put it public, we have to specify the index we want to see. We don't just
    // see everybody

    // Person public pat = Person({favoriteNumber: 7, name: "Pat"});
    // Person public mariah = Person({favoriteNumber: 16, name: "Mariah"});

    mapping(string => uint256) public nameToFavoriteNumber; // a dictionary where every name or string maps to a number

    function store(uint256 _favoriteNumber) public virtual {
        myFavoriteNumber = _favoriteNumber; // whenever we call the store function, we're going to store 
        // in our favorite variable, whatever we pass into the store function. Ensure the variable name 
        // passed into the function is not the same as the external variable name.
        // -- In order to deploy a contract, we have to send a transaction. 

        // functions and variables have the following visibility --
        // -- public, private, external and internal. default is internal. 
        // -- public functions are visible externally and internally.
        // -- private means only visible in the current contract
        // -- external means only visible externally, for functions
        // -- internal means only visible internally. 
        // favoriteNumber = favoriteNumber + 1;

    } // the things in the parenthesis are what we're gonna pass or send into our function

    // view, pure. view means we just read state on the blockchain.
    // In retrieve function, we just read what the favorite number variable is. 
    // Store function is updating and changing something on the blockchain. We send a transaction for this. 
    // view disallows modification of state. view disallows updating state. 
    // pure disallows updating state and even reading from state or storage. 
    // favoriteNumber is a storage variable. 
    // when we call a view or pure function, we don't spend gas because we don't modify the state.
    // calling a view or pure function costs gas only when a gas costing function calls it. 

    function retrieve() public view returns(uint256){ // returns key word tells us what the function is going to 
    // give us when we call it 
        return myFavoriteNumber; // we get given favorite number of type uint256
    } 

    // calldata, memory, storage
    // calldata and memory mean that the variable would only exist temporarily. for the duration of the function call. 
    // most default to memory
    // a memory variable can be changed. manipulated. if we pass a memory variable to a function, we can change it. we can't for 
    // calldata. calldata - temporary variable that can't be modified. memory - temporary variable that can be modified. storage - permanent 
    // variables that can be modified. 
    // creating a variable outside of a function becomes a storage variable to that function. 
    // no need to put memory after uint256 because uint256 is a primitive type. 
    function addPerson(string memory _name, uint256 _favoriteNumber) public {
        // arrays come built in with a function called push that allows us add elements to the array.
        // -- we could do the below --
        // Person memory newPerson = Person(_favoriteNumber, _name); 
        // listOfPeople.push(newPerson) // pushing a new person to the array
        
        listOfPeople.push(Person(_favoriteNumber, _name));
        nameToFavoriteNumber[_name] = _favoriteNumber; // much quicker way to access people's favorite number via their name.
    }
    // The EVM can read and write to several places: Stack, Memory, Storage, Transient Storage, Calldata, Code and Returndata

    // Better data structure than a list or array to use to easily find information - a mapping.
    // A mapping is a dictionary. A set of keys such that each key returns information about that key. 
    // in a mapping, the default values for all the keys is zero. 

}




// NOTES
// When this code is compiled, it is compiled into an EVM - Ethereum Virtual Machine. It is a standard for how to compile and 
// deploy smart contracts to the blockchain. Any EVM compatible blockchain can have Solidity code deployed to it. 
// Ethereum, Polygon, Arbitrum, Optimism, Zksync are all EVM compatible blockchains.
// We can create our own type in Solidity via Structs. 