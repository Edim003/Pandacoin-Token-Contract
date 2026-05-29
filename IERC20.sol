// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

interface IERC20 {


    /// @notice Emitted when tokens are transferred between addresses
    event Transfer(address indexed _from, address indexed _to, uint256 _value);

    /// @notice Emitted when an owner approves a spender
    event Approval(address indexed _owner, address indexed _spender, uint256 _value);


    /// @notice Total number of tokens in existence
    function totalSupply() external view returns (uint256);

    /// @notice Token balance of an address
    function balanceOf(address _owner) external view returns (uint256);

    /// @notice Transfer tokens from your wallet to another
    function transfer(address _to, uint256 _value) external returns (bool);

    /// @notice Check how much a spender is allowed to spend on behalf of owner
    function allowance(address _owner, address _spender) external view returns (uint256);

    /// @notice Approve a spender to use your tokens
    function approve(address _spender, uint256 _value) external returns (bool);

    /// @notice Transfer tokens on behalf of someone else (must be approved first)
    function transferFrom(address _from, address _to, uint256 _value) external returns (bool);
}