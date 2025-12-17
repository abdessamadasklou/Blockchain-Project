# 🔗 HelloWorld Blockchain DApp

<div align="center">

![Blockchain](https://img.shields.io/badge/Blockchain-Ethereum-blue?style=for-the-badge&logo=ethereum)
![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Solidity](https://img.shields.io/badge/Solidity-363636?style=for-the-badge&logo=solidity&logoColor=white)
![Truffle](https://img.shields.io/badge/Truffle-5E464D?style=for-the-badge&logo=truffle&logoColor=white)

**A decentralized application (DApp) built with Flutter and Ethereum smart contracts**

*Academic Project | Faculté des sciences d'Agadir | A.U. 2025/2026*

[Features](#-features) • [Architecture](#-architecture) • [Getting Started](#-getting-started) • [Usage](#-usage) • [Testing](#-testing)

</div>

---

## 📋 Table of Contents

- [Overview](#-overview)
- [Features](#-features)
- [Architecture](#-architecture)
- [Tech Stack](#-tech-stack)
- [Prerequisites](#-prerequisites)
- [Installation](#-installation)
- [Project Structure](#-project-structure)
- [Smart Contract](#-smart-contract)
- [Usage](#-usage)
- [Testing](#-testing)
- [Configuration](#-configuration)
- [Troubleshooting](#-troubleshooting)
- [Contributing](#-contributing)
- [License](#-license)

---

## 🌟 Overview

This project demonstrates the integration of blockchain technology with mobile application development. Built as part of the IT Excellence Center curriculum, it showcases a complete DApp that allows users to interact with Ethereum smart contracts through an intuitive Flutter interface.

The application implements a simple "Hello World" smart contract where users can store and retrieve their name on the Ethereum blockchain, demonstrating fundamental concepts of decentralized application development.

**Supervised by:** Pr. EL BAZZI Mohamed Salim

---

## ✨ Features

- 🔐 **Decentralized Storage**: Store data directly on the Ethereum blockchain
- 📱 **Cross-Platform UI**: Beautiful Flutter interface for Android/iOS/Web
- 🔄 **Real-time Updates**: Live synchronization with blockchain state
- 🧪 **Comprehensive Testing**: Automated smart contract testing with Mocha/Chai
- 🎨 **Modern Design**: Material Design UI with dark theme support
- ⚡ **Local Development**: Ganache integration for rapid development
- 🔗 **Web3 Integration**: Seamless blockchain interaction via web3dart
- 💸 **Transaction Management**: Secure transaction signing and gas estimation

---

## 🏗 Architecture

```
┌─────────────────────────────────────────┐
│         Flutter Application             │
│  ┌───────────────────────────────────┐  │
│  │      UI Layer (helloUI.dart)      │  │
│  └───────────────┬───────────────────┘  │
│                  │                       │
│  ┌───────────────▼───────────────────┐  │
│  │  State Management (Provider)      │  │
│  │  contract_linking.dart            │  │
│  └───────────────┬───────────────────┘  │
│                  │                       │
│  ┌───────────────▼───────────────────┐  │
│  │     web3dart Library              │  │
│  └───────────────┬───────────────────┘  │
└──────────────────┼─────────────────────┘
                   │ RPC/WebSocket
┌──────────────────▼─────────────────────┐
│      Ganache (Local Blockchain)        │
│  ┌───────────────────────────────────┐ │
│  │   HelloWorld Smart Contract       │ │
│  │   (Solidity ^0.5.9)               │ │
│  └───────────────────────────────────┘ │
└─────────────────────────────────────────┘
```

---

## 🛠 Tech Stack

### Frontend
- **Flutter** (v3.0.0+) - Cross-platform mobile framework
- **Dart** - Programming language
- **Provider** (v6.0.0) - State management solution
- **Material Design** - UI/UX design system

### Blockchain
- **Solidity** (v0.5.9) - Smart contract programming language
- **Truffle Suite** (v5.11.5) - Development framework
- **Ganache** (v7.0.0+) - Personal blockchain for testing
- **Web3dart** (v2.7.0) - Ethereum library for Dart

### Testing
- **Mocha** - JavaScript test framework
- **Chai** - Assertion library
- **Truffle Test** - Smart contract testing

---

## 📦 Prerequisites

Before you begin, ensure you have the following installed:

- **Node.js** (v18.0.0 or higher)
- **npm** (v10.0.0 or higher)
- **Flutter SDK** (v3.0.0 or higher)
- **Truffle** - Install globally: `npm install -g truffle`
- **Ganache** - [Download here](https://archive.trufflesuite.com/ganache/) or install CLI: `npm install -g ganache`
- **Git** - Version control system
- **VS Code** or **Android Studio** (recommended IDEs)

---

## 🚀 Installation

### 1. Clone the Repository

```bash
git clone https://github.com/YOUR_USERNAME/flutter-blockchain-dapp.git
cd flutter-blockchain-dapp
```

### 2. Install Node Dependencies

```bash
npm install
```

### 3. Install Flutter Dependencies

```bash
flutter pub get
```

### 4. Launch Ganache

**Option A: Using Ganache GUI**
- Open Ganache application
- Click "Quickstart" to create a new workspace
- Verify it's running on `http://127.0.0.1:7545`

**Option B: Using Ganache CLI**
```bash
ganache --port 7545 --host 0.0.0.0
```

### 5. Compile Smart Contracts

```bash
truffle compile
```

Expected output:
```
Compiling your contracts...
===========================
✔ Fetching solc version list
✔ Downloading compiler
> Compiling ./contracts/HelloWorld.sol
> Artifacts written to ./src/artifacts
> Compiled successfully
```

### 6. Deploy Smart Contracts

```bash
truffle migrate
```

Expected output:
```
Deploying 'HelloWorld'
----------------------
> transaction hash: 0x...
> Blocks: 0
> contract address: 0x...
> block number: 2
> account: 0x...
```

### 7. Configure Private Key

1. In Ganache, click the **key icon** (🔑) next to any account
2. Copy the **Private Key**
3. Open `lib/contract_linking.dart` and update:

```dart
final String _privateKey = "YOUR_PRIVATE_KEY_HERE"; // Paste without 0x prefix
```

### 8. Configure RPC URL (Platform-specific)

In `lib/contract_linking.dart`, set the appropriate URL:

```dart
// For Android Emulator
final String _rpcUrl = "http://10.0.2.2:7545";
final String _wsUrl = "ws://10.0.2.2:7545/";

// For iOS Simulator or Web
final String _rpcUrl = "http://127.0.0.1:7545";
final String _wsUrl = "ws://127.0.0.1:7545/";
```

### 9. Run the Application

```bash
# On Android Emulator
flutter run

# On Chrome (Web)
flutter run -d chrome

# On Windows Desktop
flutter run -d windows
```

---

## 📁 Project Structure

```
flutter-blockchain-dapp/
├── contracts/                    # Solidity smart contracts
│   ├── HelloWorld.sol           # Main DApp contract
│   └── Migrations.sol           # Truffle migrations contract
├── migrations/                   # Contract deployment scripts
│   ├── 1_initial_migration.js
│   └── 2_deploy_contracts.js
├── test/                        # Test files
│   └── helloWorld.js           # Smart contract unit tests
├── lib/                         # Flutter/Dart source code
│   ├── main.dart               # Application entry point
│   ├── helloUI.dart            # User interface components
│   └── contract_linking.dart    # Blockchain interaction logic
├── src/
│   └── artifacts/              # Compiled contract ABIs
│       └── HelloWorld.json     # Contract ABI and deployment info
├── android/                     # Android platform files
├── ios/                        # iOS platform files
├── web/                        # Web platform files
├── .gitignore                  # Git ignore rules
├── pubspec.yaml               # Flutter dependencies
├── truffle-config.js          # Truffle configuration
├── package.json               # Node.js dependencies
├── screenshot.png             # Application screenshot
└── README.md                  # Project documentation
```

---

## 📜 Smart Contract

### HelloWorld.sol

```solidity
pragma solidity ^0.5.9;

contract HelloWorld {
    string public yourName;
    
    constructor() public {
        yourName = "Unknown";
    }
    
    function setName(string memory nm) public {
        yourName = nm;
    }
}
```

### Contract Details

| Property | Value |
|----------|-------|
| **Solidity Version** | ^0.5.9 |
| **Contract Name** | HelloWorld |
| **State Variables** | yourName (string, public) |
| **Functions** | constructor(), setName(string) |
| **Network** | Ganache Local (Network ID: 5777) |
| **Chain ID** | 1337 |

### Key Features

- **State Variable**: `yourName` - Stores the user's name on-chain
- **Constructor**: Initializes the contract with "Unknown" as default
- **setName Function**: Updates the stored name (requires gas payment)
- **Public Getter**: Automatically generated getter for `yourName`

---

## 💻 Usage

### 1. Launch the Application

Ensure Ganache is running and contracts are deployed:

```bash
# Terminal 1: Start Ganache
ganache --port 7545 --host 0.0.0.0

# Terminal 2: Run Flutter app
flutter run
```

### 2. Interact with the DApp

![App Screenshot](image.png)

**Step-by-step:**

1. **View Current Name**: 
   - The app automatically fetches and displays the current name from the blockchain
   - Initial value is "Unknown"

2. **Set New Name**: 
   - Enter your name in the text field
   - Press the "Set Name" button
   - Wait 2-3 seconds for transaction confirmation
   - The UI updates automatically with your new name

3. **Monitor Blockchain State**:
   - Open Ganache to view transaction details
   - Check gas costs, block information, and account balances

### 3. Transaction Flow

```
User Input → Flutter UI → contract_linking.dart
                              ↓
                        Sign Transaction
                              ↓
                        Send to Ganache
                              ↓
                        Mine Block
                              ↓
                    Update UI with New State
```

---

## 🧪 Testing

### Run Smart Contract Tests

```bash
truffle test
```

### Expected Output

```
Using network 'development'.

Compiling your contracts...
===========================
> Everything is up to date, there is nothing to compile.

  Contract: HelloWorld
    ✓ Hello World Testing (125ms)

  1 passing (3s)
```

### Test Coverage

The test suite verifies:
- ✅ Contract deployment success
- ✅ Initial state (name = "Unknown")
- ✅ Name setting functionality
- ✅ State persistence across calls
- ✅ Transaction execution

### Test File (test/helloWorld.js)

```javascript
const HelloWorld = artifacts.require("HelloWorld");

contract("HelloWorld", () => {
  it("Hello World Testing", async () => {
    const helloWorld = await HelloWorld.deployed();
    await helloWorld.setName("User Name");
    const result = await helloWorld.yourName();
    assert(result === "User Name");
  });
});
```

### Writing Additional Tests

Add new test cases:

```javascript
it("should initialize with Unknown", async () => {
  const instance = await HelloWorld.deployed();
  const name = await instance.yourName();
  assert.equal(name, "Unknown");
});

it("should update name correctly", async () => {
  const instance = await HelloWorld.deployed();
  await instance.setName("Alice");
  const result = await instance.yourName();
  assert.equal(result, "Alice");
});
```

---

## 🔧 Configuration

### Truffle Configuration (truffle-config.js)

```javascript
module.exports = {
  networks: {
    development: {
      host: "127.0.0.1",     // Localhost
      port: 7545,            // Ganache default port
      network_id: "*",       // Match any network id
    },
  },
  contracts_build_directory: "./src/artifacts/",
  compilers: {
    solc: {
      version: "0.5.9",      // Solidity compiler version
      optimizer: {
        enabled: false,
        runs: 200
      }
    }
  }
};
```

### Flutter Configuration (pubspec.yaml)

```yaml
dependencies:
  flutter:
    sdk: flutter
  provider: ^6.0.0
  web3dart: ^2.7.0
  http: ^1.1.0
  web_socket_channel: ^2.4.0

flutter:
  uses-material-design: true
  assets:
    - src/artifacts/HelloWorld.json
```

### Ganache Settings

| Setting | Value |
|---------|-------|
| **Hostname** | 127.0.0.1 |
| **Port** | 7545 |
| **Network ID** | 5777 |
| **Chain ID** | 1337 |
| **Gas Limit** | 6721975 |
| **Gas Price** | 20000000000 wei |

---

## 🤝 Contributing

Contributions are welcome! Please follow these guidelines:

### How to Contribute

1. **Fork** the repository
2. **Create** a feature branch:
   ```bash
   git checkout -b feature/AmazingFeature
   ```
3. **Commit** your changes:
   ```bash
   git commit -m 'feat: add amazing feature'
   ```
4. **Push** to the branch:
   ```bash
   git push origin feature/AmazingFeature
   ```
5. **Open** a Pull Request

### Commit Convention

Follow [Conventional Commits](https://www.conventionalcommits.org/):

| Type | Description |
|------|-------------|
| `feat:` | New features |
| `fix:` | Bug fixes |
| `docs:` | Documentation changes |
| `style:` | Code style changes |
| `refactor:` | Code refactoring |
| `test:` | Test additions/changes |
| `chore:` | Maintenance tasks |

### Code Style

- Follow [Dart Style Guide](https://dart.dev/guides/language/effective-dart/style)
- Use `flutter format` before committing
- Ensure all tests pass: `truffle test && flutter test`

---

## 📚 Learning Resources

### Documentation
- [Solidity Documentation](https://docs.soliditylang.org/) - Smart contract language
- [Truffle Suite Docs](https://trufflesuite.com/docs/) - Development framework
- [Web3dart Package](https://pub.dev/packages/web3dart) - Ethereum for Dart
- [Flutter Documentation](https://flutter.dev/docs) - UI framework
- [Ethereum Development](https://ethereum.org/developers) - Blockchain basics

### Tutorials
- [CryptoZombies](https://cryptozombies.io/) - Interactive Solidity tutorial
- [Ethereum Smart Contract Best Practices](https://consensys.github.io/smart-contract-best-practices/)
- [Flutter & Blockchain Tutorial](https://flutter.dev)

### Community
- [Ethereum Stack Exchange](https://ethereum.stackexchange.com/)
- [Flutter Community](https://flutter.dev/community)
- [Truffle Gitter](https://gitter.im/ConsenSys/truffle)

---

## 🐛 Troubleshooting

### Common Issues and Solutions

#### Issue: Ganache Connection Failed

**Error:**
```
CONNECTION ERROR: Couldn't connect to node http://127.0.0.1:7545
```

**Solutions:**
1. Verify Ganache is running:
   ```bash
   # Check if Ganache is active
   curl http://127.0.0.1:7545
   ```
2. Check RPC URL in `contract_linking.dart` matches Ganache settings
3. For Android Emulator, use `10.0.2.2` instead of `127.0.0.1`
4. Restart Ganache and redeploy contracts:
   ```bash
   truffle migrate --reset
   ```

#### Issue: Contract Deployment Fails

**Error:**
```
Error: Contract deployment failed
```

**Solutions:**
1. Reset Ganache workspace
2. Ensure sufficient ETH balance in deployer account
3. Run migration with reset flag:
   ```bash
   truffle migrate --reset
   ```
4. Check Solidity compiler version matches contract pragma

#### Issue: Transaction Signature Error

**Error:**
```
RPCError: Invalid signature v value
```

**Solutions:**
1. Verify private key is correct (without `0x` prefix)
2. Check chainId in `contract_linking.dart` (use 1337 for Ganache)
3. Ensure credentials are properly loaded:
   ```dart
   _credentials = EthPrivateKey.fromHex(_privateKey);
   ```

#### Issue: CORS Error (Web Platform)

**Error:**
```
Access to XMLHttpRequest blocked by CORS policy
```

**Solution:**
Launch Ganache with CORS enabled:
```bash
ganache --port 7545 --host 0.0.0.0 --cors.origin "*"
```

#### Issue: Hot Reload Not Working

**Solution:**
Press `R` (capital R) in terminal for hot restart instead of `r` (lowercase).

#### Issue: Artifacts Not Found

**Error:**
```
Unable to load asset: src/artifacts/HelloWorld.json
```

**Solutions:**
1. Verify artifacts directory exists
2. Recompile and migrate contracts:
   ```bash
   truffle compile
   truffle migrate
   ```
3. Check `pubspec.yaml` includes assets:
   ```yaml
   flutter:
     assets:
       - src/artifacts/HelloWorld.json
   ```
4. Run `flutter pub get` and restart app

---

## 📄 License

This project is developed as part of the academic curriculum at **Faculté des sciences d'Agadir**, Centre d'Excellence IT.

For educational and learning purposes.

---

## 👨‍🏫 Acknowledgments

- **Pr. EL BAZZI Mohamed Salim** - Course Supervisor and Mentor
- **Centre d'Excellence IT** - Faculté des sciences d'Agadir

---

<div align="center">

**Built with ❤️ for learning blockchain development**

*If you found this project helpful, please consider giving it a ⭐*


[⬆ Back to Top](#-helloworld-blockchain-dapp)

</div>