// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import "./IERC20.sol";

contract DeployToken {
    string public name = "Pandacoin";
    string public symbol = "PND";
    uint8 public decimals = 18;
    uint256 private _totalSupply;

    mapping (address => uint256) private balanceOf;
    mapping (address => mapping(address => uint256)) private allowance;

    constructor(uint256 _initialsupply) {
        _totalSupply = _initialsupply * (10 ** uint256(decimals));
        balanceOf[msg.sender] = _totalSupply;
        emit Transfer(address(0), msg.sender, _totalSupply);
    }

    /// @notice Total number of tokens in existence
    function totalSupply() external view returns (uint256) {
        return _totalSupply;
    }

    /// @notice Token balance of an address
    function balanceOf(address _owner) external view returns (uint256) {
        return balanceOf[_owner];
    }

    /// @notice Transfer tokens from your wallet to another
    function transfer(address _to, uint256 _value) external returns (bool) {
        require(balanceOf[msg.sender] >= _value, "Insufficient Balance");
        balanceOf[msg.sender] -= _value;
        balanceOf[_to] += _value;
        emit Transfer(msg.sender, _to, _value);
        return true;
    }

    /// @notice Check how much a spender is allowed to spend on behalf of owner
    function allowance(address _owner, address _spender) external view returns (uint256) {
        return allowance[_owner][_spender];
    }

    /// @notice Approve a spender to use your tokens
    function approve(address _spender, uint256 _value) external returns (bool) {
        allowance[_owner][_spender] = _value;
        emit Approval(msg.sender, _spender, _value);
        return true;
    }

    /// @notice Transfer tokens on behalf of someone else (must be approved first)
    function transferFrom(address _from, address _to, uint256 _value) external returns (bool) {
        require (balanceOf[_from] >= _value);
        require (allowance[_owner][_spender] >= _value);
        balanceOf[_from] -= _value;
        balanceOf[_to] -= _value;
        emit Transfer(_from, _to, _value);
        return true;
    }

}