// SPDX-License-Identifier: MIT
pragma solidity ^0.8.28;

import {BoxV2} from "../src/BoxV2.sol";
import {BoxV1} from "../src/BoxV1.sol";
import {Test} from "forge-std/Test.sol";
import {DeployBox} from "../script/deployBox.s.sol";
import {UpgradeBox} from "../script/UpgradeBox.s.sol";

contract DeployAndUpgrade is Test {
    address public proxy;
    DeployBox deployer;
    UpgradeBox upgrader;

    function setUp() public {
        deployer = new DeployBox();
        upgrader = new UpgradeBox();
        proxy = deployer.run();
    }

    function testProxyStartWithV1() public {
        vm.expectRevert();
        BoxV2(proxy).store(1);
    }

    function testupgradebBox() public {
        BoxV2 boxV2 = new BoxV2();
        upgrader.upgradeProxy(proxy, address(boxV2));
        uint256 version = BoxV2(proxy).getVersion();
        assertEq(version, 2);
        BoxV2(proxy).store(2);
        assertEq(BoxV2(proxy).getValue(), 2);
    }
}
