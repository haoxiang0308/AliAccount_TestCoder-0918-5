// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract EventExample {
    // 定义一个事件，用于记录数值更新
    event ValueUpdated(address indexed updater, uint256 oldValue, uint256 newValue, string message);

    uint256 public value;

    constructor(uint256 initialValue) {
        value = initialValue;
    }

    // 更新数值的函数，会触发事件
    function updateValue(uint256 newValue, string memory message) public {
        uint256 oldValue = value;
        value = newValue;
        
        // 触发事件
        emit ValueUpdated(msg.sender, oldValue, newValue, message);
    }

    // 获取当前数值
    function getValue() public view returns (uint256) {
        return value;
    }
}