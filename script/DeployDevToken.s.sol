// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import "forge-std/Script.sol";
import "../src/DevToken.sol";

contract DeployDevToken is Script {
    function run() external returns (DevToken) {
        address deployer = vm.envAddress("DEPLOYER_ADDRESS");
        
        vm.startBroadcast();
        DevToken token = new DevToken(deployer);
        vm.stopBroadcast();

        console.log("DevToken deployed at:", address(token));
        console.log("Owner:", deployer);
        console.log("Max Supply:", token.MAX_SUPPLY());
        
        return token;
    }
}