// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.0;

contract SenderBalance {
    address constant SENDER = 0x0000000000000000000000000000000000010000;
    uint256 senderBalanceAtDeploy;

    constructor() payable {
        senderBalanceAtDeploy = SENDER.balance;
    }

    event Log(uint256 senderBalanceAtDeploy, uint256 senderBalanceNow, address sender, uint256 msgValue);

    function checkSenderBalance() public payable {
        emit Log(senderBalanceAtDeploy, msg.sender.balance, msg.sender, msg.value);
        assert(msg.value == 0);
    }
}
