// SPDX-License-Identifier: MIT

pragma solidity ^0.8.0;

contract Counter {
    address private immutable owner;
    int256 private count;

    event CountChanged(int256 newCount);

    modifier onlyOwner() {
        require(msg.sender == owner, "Not the owner");
        _;
    }

    constructor() {
        owner = msg.sender;
    }

    function increment() public {
        count += 1;
        emit CountChanged(count);
    }

    function decrement() public {
        count -= 1;
        emit CountChanged(count);
    }

    function reset(int256 value) public onlyOwner {
        count = value;
        emit CountChanged(count);
    }

    function setToIfGreater(int256 value) public {
        if (value > count) {
            count = value;
            emit CountChanged(count);
        }
    }

    function get() public view returns (int256) {
        return count;
    }
}
