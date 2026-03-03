# DevToken (DVT)

A simple ERC-20 token built with Solidity and Foundry.

## Features
- Mint tokens (owner only)
- Burn tokens (any holder)
- Max supply: 1,000,000 DVT
- Custom errors for gas efficiency

## Tech Stack
- Solidity 0.8.24
- Foundry
- OpenZeppelin Contracts

## Deployed Contract
- Network: Sepolia Testnet
- Address: `0xD6260eaB9B92987dC31fA3D50046F7E7C7Bc5844`
- Etherscan: [View Contract](https://sepolia.etherscan.io/address/0xD6260eaB9B92987dC31fA3D50046F7E7C7Bc5844)

## Run Tests
forge test -v

## Deploy
forge script script/DeployDevToken.s.sol --rpc-url sepolia --broadcast --verify