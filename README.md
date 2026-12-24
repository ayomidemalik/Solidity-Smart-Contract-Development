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