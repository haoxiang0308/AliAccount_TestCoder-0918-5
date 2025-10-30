// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract BalanceStorage {
    // Mapping to store balances for addresses
    mapping(address => uint256) public balances;
    
    // Function to set a balance for an address
    function setBalance(address _account, uint256 _amount) public {
        balances[_account] = _amount;
    }
    
    // Function to get the balance of an address
    function getBalance(address _account) public view returns (uint256) {
        return balances[_account];
    }
    
    // Function to increase balance
    function addBalance(address _account, uint256 _amount) public {
        balances[_account] += _amount;
    }
}