# Product Authenticity Verifier using Blockchain

[![Ethereum](https://img.shields.io/badge/Blockchain-Ethereum-blue.svg)](https://ethereum.org/)
[![Web3.js](https://img.shields.io/badge/Web3.js-1.7.0-green.svg)](https://web3js.readthedocs.io/)

A decentralized web application built on Ethereum that enables manufacturers to issue limited-edition products as unique digital certificates on the blockchain, allowing secure ownership transfers and instant authenticity verification. Combat counterfeiting with tamper-proof records—every product has a verifiable history!

## 🚀 Overview

In an era of rampant counterfeiting, **Product Authenticity Verifier** leverages Ethereum smart contracts to create immutable digital twins for physical products. Manufacturers can mint "editions" of luxury goods (e.g., watches, art, sneakers), assign them unique IDs, and track ownership via blockchain. Buyers can verify authenticity in seconds, ensuring transparency and trust.

- **Why Blockchain?** Immutable, decentralized ledger prevents forgery—once issued, a product's history can't be altered.
- **Demo Contract:** Deployed on Ethereum at [0xfE58768b9fAa5222387c9C9321F8E59916c3fFB1](https://sepolia.etherscan.io/address/0xfe58768b9faa5222387c9c9321f8e59916c3ffb1).

## ✨ Features

- **Issue Products**: Manufacturers mint limited-edition items with unique IDs, names, edition sizes, and numbers. Restricted to the contract's manufacturer address.
- **Transfer Ownership**: Securely hand off products to new owners via Ethereum addresses—emits events for full audit trails.
- **Verify Authenticity**: Enter a product ID to retrieve details (name, edition info, current owner) directly from the blockchain.
- **Transaction History**: Browse all issued and transferred products in a clean table, including block numbers for traceability.
- **MetaMask Integration**: Seamless wallet connection for signing transactions—no backend servers needed.
- **Responsive UI**: Built with Bootstrap for mobile/desktop compatibility.

| Feature | Description | Access |
|---------|-------------|--------|
| **Issue** | Create new products | [issue.html](issue.html) |
| **Transfer** | Update ownership | [transfer.html](transfer.html) |
| **Verify** | Check details | [verify.html](verify.html) |
| **History** | View all events | [history.html](history.html) |

## 🛠 Tech Stack

- **Frontend**: HTML5, CSS3 (Bootstrap 5.3), Vanilla JavaScript
- **Blockchain**: Solidity (Smart Contract), Web3.js (1.7.0) for Ethereum interaction
- **Wallet**: MetaMask for account management and transaction signing
- **Deployment**: Static hosting (e.g., GitHub Pages, Vercel); Contract on Ethereum Mainnet/Testnet

### Smart Contract Highlights
- **ABI**: Full interface for issuing, transferring, and verifying products (see `contractABI` in JS files).
- **Key Functions**:
  - `issueProduct(string productID, string name, uint256 editionSize, uint256 editionNumber)`
  - `transferProduct(string productID, address newOwner)`
  - `verifyProduct(string productID)` → Returns (name, editionSize, editionNumber, owner)
- **Events**:
  - `ProductIssued`: Tracks minting.
  - `ProductTransferred`: Logs ownership changes.
- **Security**: Only manufacturer can issue; owner-only transfers; Reverts on invalid IDs.

## 📋 Quick Start

1. **Clone the Repo**:
   ```
   git clone https://github.com/yourusername/product-authenticity-verifier.git
   cd product-authenticity-verifier
   ```

2. **Install MetaMask**: Ensure [MetaMask](https://metamask.io/) is installed and connected to an Ethereum network (e.g., Sepolia Testnet for dev).

3. **Open in Browser**: Serve locally (e.g., via `Live Server` in VS Code) or host on GitHub Pages. Navigate to:
   - [Issue](issue.html)
   - [Transfer](transfer.html)
   - [Verify](verify.html)
   - [History](history.html)

4. **Set Manufacturer**: Deploy the contract and update the `manufacturer` address in your deployment script (not included—use Remix IDE).

5. **Interact**:
   - Connect MetaMask on any page.
   - Issue a product (manufacturer account only).
   - Transfer/Verify using the product ID.

**Note**: For testing, use Remix to deploy the contract and update `contractAddress` in JS files.

## 🔒 Security & Limitations

- **Gas Optimization**: Simple contract—low fees for mainnet.
- **Edge Cases**: Handles invalid IDs, non-existent products, and ownership checks.
- **Improvements**: Add IPFS for product images/metadata; Multi-chain support (e.g., Polygon).

## 🤝 Contributing

1. Fork the repo.
2. Create a feature branch (`git checkout -b feature/AmazingFeature`).
3. Commit changes (`git commit -m 'Add some AmazingFeature'`).
4. Push to branch (`git push origin feature/AmazingFeature`).
5. Open a Pull Request!

## 🙏 Acknowledgments

- Built with ❤️ using Ethereum, Web3.js, and Bootstrap.
- Inspired by supply chain DApps—let's make counterfeiting obsolete!

**Star this repo if it helps! 🌟** Questions? Open an issue.
