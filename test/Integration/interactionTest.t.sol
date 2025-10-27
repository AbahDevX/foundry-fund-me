// SPDX-License-Identifier: SEE LICENSE IN LICENSE
pragma solidity ^0.8.19;

import {Test, console} from "forge-std/Test.sol";
import {DeployFundMe} from "../../script/DeployFundMe.s.sol";
import {FundMe} from "../../src/FundMe.sol";
import {FundFundMe, WithdrawFundMe} from "../../script/interactions.s.sol";

contract interactionsTest is Test {
    FundMe fundMe;
    uint256 constant SEND_VALUE = 0.1 ether;
    uint256 constant STARTING_BALANCE = 10 ether;
    address USER = makeAddr("user");

    function setUp() public {
        DeployFundMe deployFundMe = new DeployFundMe();
        fundMe = deployFundMe.run();
    }

    function testUserCanFundInteraction() public {
        // arrange
        vm.deal(USER, STARTING_BALANCE);
        FundFundMe fundFundMe = new FundFundMe();
        // uint256 fundMeStartingBalance = address(fundMe).balance;
        // uint256 fundedAmount = 0.1 ether;

        // act
        vm.deal(address(fundFundMe), 1 ether);
        fundFundMe.fundFundMe(address(fundMe));
        address funder = fundMe.getFunders(0);

        WithdrawFundMe withdrawFundMe = new WithdrawFundMe();
        withdrawFundMe.withdrawFundMe(address(fundMe));
        // assert

        uint256 fundMeEndingBalance = address(fundMe).balance;
        console.log("FundMe owner:", fundMe.getOwner());
        console.log("This test contract:", address(this));
        assertEq(fundMeEndingBalance, 0);
        // assertEq(fundMeStartingBalance + fundedAmount, fundMeEndingBalance);
        assertEq(address(fundFundMe), funder);
    }
}
