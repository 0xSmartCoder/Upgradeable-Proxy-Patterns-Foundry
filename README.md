#  UUPS Upgradeable Proxy Pattern (Foundry)

This project demonstrates a **UUPS (Universal Upgradeable Proxy Standard)** smart contract system using **Foundry** and **OpenZeppelin Upgradeable Contracts**.

It includes deployment scripts, upgrade logic, and proxy-based architecture for safe contract upgrades without losing state.

---

## 📌 Project Overview

This system uses:

- ERC1967 Proxy
- UUPS Upgradeable Pattern
- OpenZeppelin Upgradeable Contracts
- Foundry for development & testing

The main idea is to upgrade smart contract logic without changing the proxy address, while preserving storage data.

---

## 📂 Project Structure

src/
BoxV1.sol → Initial implementation
BoxV2.sol → Upgraded implementation

script/
deployBox.s.sol → Deployment script
UpgradeBox.s.sol → Upgrade script

test/
DeployAndUpgrade.s.sol → Tests for upgrade flow

---

## ⚙️ How It Works

1. Deploy BoxV1 implementation  
2. Deploy ERC1967 Proxy  
3. Proxy points to BoxV1  
4. Upgrade to BoxV2 using upgradeToAndCall  
5. Proxy now executes BoxV2 logic while keeping same state  
---
## 🔐 Environment Variables (.env Required)

This project requires a `.env` file to store sensitive configuration like RPC URLs and private keys.

Create a `.env` file in the root directory:

SEPOLIA_RPC_URL=your_sepolia_rpc_url
PRIVATE_KEY=your_wallet_private_key
ETHERSCAN_API_KEY=your_etherscan_api_key (optional)

---
## 🚀 Deployment (Sepolia Example)

### Step 1: Build
forge build

### Step 2: Deploy
bash makeDeploy.sh

---

## 🔄 Upgrade Flow

Upgrade is handled using UUPS:

function _authorizeUpgrade(address newImplementation) internal override {}

Only authorized users (usually owner) can upgrade the contract.

---

## 🧪 Testing

forge test

---

## 📊 Key Features

- Upgradeable smart contracts without changing proxy address  
- Secure upgrade mechanism using OpenZeppelin UUPS  
- Separation of logic (implementation) and storage (proxy)  
- Real-world upgrade pattern used in DeFi protocols  

---

## ⚠️ Important Notes

- Never store logic in proxy contract  
- Always protect _authorizeUpgrade  
- Proxy holds storage, implementation holds logic  
- Changing implementation does not reset state  

---

## 🛠️ Tech Stack

- Solidity ^0.8.x  
- Foundry  
- OpenZeppelin Contracts  
- ERC1967 Proxy Pattern  

---

## 📜 License

MIT
