// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;


/// @title Unanimous Wallet Smart Contract
/// @notice This contract allows multiple members to approve and execute transactions unanimously
/// @dev Ensures all members must approve before execution
contract UnanimousWallet {

    // Store members
    address[] public members;
    mapping(address => bool) public isMember;

    // Transaction structure
    struct Transaction {
        address to;
        uint amount;
        bool executed;
        uint approvalCount;
    }

    // Store all transactions
    Transaction[] public transactions;

    // Track approvals (txId => member => approved or not)
    mapping(uint => mapping(address => bool)) public approvals;

    // Event (IMPORTANT for assignment)
    event transactionExecuted(uint txId, address to, uint amount);

    // Constructor to initialize members
    constructor(address[] memory _members) {
        require(_members.length > 0, "Members required");

        for(uint i = 0; i < _members.length; i++) {
            members.push(_members[i]);
            isMember[_members[i]] = true;
        }
    }

    // Modifier to restrict access
    modifier onlyMember() {
        require(isMember[msg.sender], "Not a member");
        _;
    }

    /// @notice Propose a new transaction
    /// @param _to Receiver address
    /// @param _amount Amount to send
    function proposeTransaction(address _to, uint _amount) public onlyMember {
        transactions.push(Transaction({
            to: _to,
            amount: _amount,
            executed: false,
            approvalCount: 0
        }));
    }

    /// @notice Approve a transaction
    /// @param _txId Transaction ID
    function approveTransaction(uint _txId) public onlyMember {
        require(_txId < transactions.length, "Invalid transaction");
        require(!transactions[_txId].executed, "Already executed");
        require(!approvals[_txId][msg.sender], "Already approved");

        approvals[_txId][msg.sender] = true;
        transactions[_txId].approvalCount++;
    }

    /// @notice Execute transaction after full approval
    /// @param _txId Transaction ID
    function executeTransaction(uint _txId) public onlyMember {
    require(_txId < transactions.length, "Invalid transaction");

    Transaction storage txn = transactions[_txId];

    require(!txn.executed, "Already executed");
    require(txn.approvalCount == members.length, "Not fully approved");

    txn.executed = true;

    (bool success, ) = payable(txn.to).call{value: txn.amount}("");
    require(success, "Transfer failed");

    emit transactionExecuted(_txId, txn.to, txn.amount);
}

    // Receive Ether into contract
    receive() external payable {}
}