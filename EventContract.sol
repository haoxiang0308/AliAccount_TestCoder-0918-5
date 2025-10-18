// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract EventExample {
    // Define events
    event Transfer(address indexed from, address indexed to, uint256 value);
    event Deposit(address indexed user, uint256 amount);
    event Withdrawal(address indexed user, uint256 amount);
    
    mapping(address => uint256) public balances;
    
    // Function to deposit funds - triggers Deposit event
    function deposit() public payable {
        require(msg.value > 0, "Amount must be greater than 0");
        
        balances[msg.sender] += msg.value;
        
        // Trigger the Deposit event
        emit Deposit(msg.sender, msg.value);
    }
    
    // Function to withdraw funds - triggers Withdrawal event
    function withdraw(uint256 amount) public {
        require(balances[msg.sender] >= amount, "Insufficient balance");
        
        balances[msg.sender] -= amount;
        payable(msg.sender).transfer(amount);
        
        // Trigger the Withdrawal event
        emit Withdrawal(msg.sender, amount);
    }
    
    // Function to transfer funds - triggers Transfer event
    function transfer(address to, uint256 value) public {
        require(balances[msg.sender] >= value, "Insufficient balance");
        require(to != address(0), "Invalid recipient address");
        
        balances[msg.sender] -= value;
        balances[to] += value;
        
        // Trigger the Transfer event
        emit Transfer(msg.sender, to, value);
    }
    
    // Function to get balance
    function getBalance() public view returns (uint256) {
        return balances[msg.sender];
    }
}