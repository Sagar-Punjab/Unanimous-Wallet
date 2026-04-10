# Unanimous Wallet Smart Contract

## Objective
This project implements a multi-signature (unanimous) wallet where all members must approve a transaction before execution.

---

## Tools Used
- Geth (Local Ethereum Node)
- MetaMask
- Solidity
- Remix IDE

---

## Features
- Multiple wallet members
- Transaction proposal system
- Approval tracking
- Execution only after unanimous approval
- Prevention of double execution

---

## Workflow
1. Deploy contract with member addresses
2. Fund the contract with Ether
3. Propose transaction
4. Members approve transaction
5. Execute after all approvals

---

## Failure Cases
- Execution without full approval → Rejected
- Double execution → Prevented

---

## How to Run
1. Start Geth node:
   ```
   geth --http --http.api personal,eth,net,web3,miner --allow-insecure-unlock
   ```
2. Connect MetaMask to:
   ```
   http://127.0.0.1:8545
   ```
3. Deploy contract using Remix
4. Interact using MetaMask accounts

---

## Screenshots
See `/screenshots` folder

---

## Report
Available in `/report` folder

