# Solidity-Smart-Contract-Development
Smart contracts, exercises, and projects built while completing Patrick Collins' Cyfrin Updraft Solidity Smart Contract Development course.

# NOTES - Foundry
New RPC URL (In MetaMask Settings) - This is actual https endpoint that we send API calls to when we send transactions. Whenever we interact with metamask, whether sending a transaction or deploying a contract, we're actually making an API call to the RPC URL. This RPC URL is the most important thing needed to send a transaction to a blockchain. 

infura.io - This is the domain of infura, a major blockchain node infrastructure provider. 

to run anvil -- anvil, then in a new terminal, forge create --interactive, then I enter one of the private keys from the previous anvil terminal

The Basic Way to Deploy to any blockchain - forge create SimpleStorage --rpc-url xxxx --private-key xxxx

Since we do not want to put our private keys in plain text, we can encrypt them using ERC-2335, which encrypts our private keys into a json format. 

cast wallet import defaultKey --interactive

forge script script/DeployFundMe.s.sol:DeployFundMe --rpc-url http://localhost:8545 --account defaultKey --sender 0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266 --broadcast -vvvv

For Convention purposes, scripts have a ".s.sol" file convention. 

forge-std is forge standard library

Inside every deploy or script contract, we need our main function, called "run", which is the command that is called, when we deploy our contract.

vm.startBroadcast(); -- vm is a special keyword in the forge standard library. vm cheatcodes only work in foundry. 
what this vm.startBroadcast() function does is that it tells the code that everything after the line in which is called, should be sent to the RPC, and when we're done broadcasting, we can vm.stopBroadcast()

Everything between startBroadcast and stopBroadcast is what we actually want to deploy. 
new keyword creates a new contract in solidity. 

In Foundry if you don't specify an RPC URL, it will just automatically deploy the contract or run the script on a temporary anvil chain. -- anvil not running when "forge script script/DeploySimpleStorage.s.sol". 
It spun up a temporary anvil blockchain, deployed SimpleStorage and tore it back down at the end. 
If we specify rpc url, it would look like -- forge script script/DeploySImpleStorage.s.sol --rpc-url http://127
.0.0.1:8545
If we actually want to deploy to the blockchain, we use the following command -- forge script script/DeploySImpleStorage.s.sol --rpc-url http://127.0.0.1:8545 --broadcast --private-key xxxx 

The above is how we deploy our contracts through the scripting commands. 

What is a Transaction really? 
dry-run is a folder we get whenever we don't have a blockchain running
in dryrun:run-latest.json, we see details of the transaction. This is what is getting sent on the chain. That is what we send to the RPC URL. That is the data we actually send.
cast enables us to convert between hex and numbers easily e.g. cast --to-base 0xb296a dec -- this converts the hex to a decimal number.

Whenever we send a transaction, there's a signature happening. We are signing a transaction and then we are sending it. Only the private key can sign the transaction. 

nonce is counter for transaction. count transaction. nonce increments everytime we send a transaction. 

We can interact with our contracts via scripts, but the other way is directly through our command line. 

Following, we stored our private key and rpc url in a .env file and called it in the terminal via -- 
forge script script/DeploySImpleStorage.s.sol --rpc-url $RPC_URL --broadcast --private-key $PRIVATE_KEY
-- this helped a bit with security since we don't want to just have our private key written in the CLI in the open, but we stored the details in plaintext - .env

We do not want to launch production with .env files even though we have .env in the .gitignore

For the moment, a $PRIVATE_KEY in .env file is cool. So long as we don't expose the .env file. But for real money, we would not do that. We will use --interactive or a keystore file with a password (once foundry adds that; if they haven't yet).

cast commands -- send
this is used to sign and publish a transaction. If we want to call store function from the command line, 
-- cast send contractaddress "signature(which is the function and the input type it needs)" what_we're_passing_into_the_function rpc_url private_key

example below 
-- cast send 0x5FbDB2315678afecb367f032d93F642f64180aa3 "store(uint256)" 123 --rpc-url $RPC_URL --private-key $PRIVATE_KEY

cast call is used to read off the blockchain. 

send is yellow button in remix
call is blue button in remix

cast send - writes data - State-changing operations require a real transaction signed by an account that pays gas, so cast send requires a private key (or signer).
cast call - reads data - Because reading data doesn't create a transaction or spend gas, no cryptographic signature or private key is needed.

-- TestNet Demo --
If we actually need to do for a testnet, we would get an RPC URL for an actual testnet. 