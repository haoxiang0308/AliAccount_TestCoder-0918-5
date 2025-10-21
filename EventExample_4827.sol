// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract EventExample {
    // 定义事件
    event Transfer(address indexed from, address indexed to, uint256 value);
    event LogMessage(string message, uint256 timestamp);
    
    // 存储一些状态变量
    mapping(address => uint256) public balances;
    
    constructor() {
        balances[msg.sender] = 1000;
    }
    
    // 触发事件的函数
    function sendFunds(address _to, uint256 _value) public returns (bool) {
        require(balances[msg.sender] >= _value, "Insufficient balance");
        
        balances[msg.sender] -= _value;
        balances[_to] += _value;
        
        // 触发Transfer事件
        emit Transfer(msg.sender, _to, _value);
        
        // 触发LogMessage事件
        emit LogMessage("Transfer completed", block.timestamp);
        
        return true;
    }
    
    // 另一个触发事件的函数
    function deposit(uint256 _amount) public {
        balances[msg.sender] += _amount;
        emit LogMessage("Deposit made", block.timestamp);
    }
}