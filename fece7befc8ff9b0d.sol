// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract BalanceMapping {
    // Mapping para almacenar balances de usuarios
    mapping(address => uint256) public balances;
    
    // Función para depositar fondos
    function deposit() public payable {
        require(msg.value > 0, "El valor debe ser mayor a 0");
        balances[msg.sender] += msg.value;
    }
    
    // Función para retirar fondos
    function withdraw(uint256 amount) public {
        require(balances[msg.sender] >= amount, "Saldo insuficiente");
        balances[msg.sender] -= amount;
        payable(msg.sender).transfer(amount);
    }
    
    // Función para consultar el balance
    function getBalance() public view returns (uint256) {
        return balances[msg.sender];
    }
    
    // Función para consultar el balance de una dirección específica
    function getBalanceOf(address account) public view returns (uint256) {
        return balances[account];
    }
}