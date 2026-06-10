//SPDX-License-Identifier: MIT
pragma solidity ^0.8.28;

import {BoxV2} from "../src/BoxV2.sol";
import {BoxV1} from "../src/BoxV1.sol";
import {Script} from "forge-std/Script.sol";
import {ERC1967Proxy} from "@openzeppelin/contracts/proxy/ERC1967/ERC1967Proxy.sol";
import {DevOpsTools} from "lib/foundry-devops/src/DevOpsTools.sol";

contract UpgradeBox is Script {
    function run() external returns (address) {
        address proxyAddress = DevOpsTools.get_most_recent_deployment(
            "ERC1967Proxy",
            block.chainid
        );
        vm.startBroadcast();
        BoxV2 boxV2 = new BoxV2();
        vm.stopBroadcast();
        address proxy = upgradeProxy(proxyAddress, address(boxV2));
        return proxy;
    }

    function upgradeProxy(
        address proxyAddress,
        address newImplementation
    ) public returns (address) {
        BoxV1 proxy = BoxV1(proxyAddress);
        proxy.upgradeToAndCall(newImplementation, "");
        return address(proxy);
    }
}
