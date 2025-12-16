# 🔗 Flutter Blockchain DApp

Application décentralisée (DApp) développée avec **Flutter** et connectée à la blockchain **Ethereum** via **Truffle** et **Ganache**.

![App Screenshot](image.png)

## 📱 Aperçu

Cette application permet d'interagir avec un smart contract Ethereum pour :
- ✅ Lire des données depuis la blockchain
- ✅ Écrire des données sur la blockchain
- ✅ Gérer les transactions de manière sécurisée

## 🛠️ Technologies utilisées

- **Flutter** - Framework UI multiplateforme
- **Solidity** - Langage de smart contracts
- **Truffle** - Framework de développement Ethereum
- **Ganache** - Blockchain locale pour tests
- **Web3dart** - Bibliothèque Dart pour interagir avec Ethereum

## 📂 Structure du projet
flutter-blockchain-dapp/
├── contracts/           # Smart contracts Solidity
│   └── HelloWorld.sol
├── migrations/          # Scripts de déploiement
├── test/               # Tests du smart contract
├── lib/                # Code source Flutter
│   ├── main.dart
│   ├── helloUI.dart
│   └── contract_linking.dart
├── src/artifacts/      # ABI des contrats compilés
└── truffle-config.js   # Configuration Truffle
## 🚀 Installation

### 1. Prérequis

- Node.js (v18+)
- Flutter SDK
- Truffle
- Ganache

### 2. Installation des dépendances
```bash
# Installer Truffle
npm install -g truffle

# Installer Ganache CLI
npm install -g ganache

# Installer les dépendances Flutter
flutter pub get
```

### 3. Déployer le smart contract
```bash
# Lancer Ganache
ganache --port 7545 --host 0.0.0.0

# Dans un nouveau terminal
truffle compile
truffle migrate
```

### 4. Configurer l'application

Modifiez `lib/contract_linking.dart` :
- Ajoutez votre clé privée Ganache
- Vérifiez l'URL RPC selon votre plateforme :
  - Android Emulator : `http://10.0.2.2:7545`
  - iOS Simulator : `http://127.0.0.1:7545`
  - Web : `http://127.0.0.1:7545`

### 5. Lancer l'application
```bash
# Sur Android Emulator
flutter run

# Sur Chrome
flutter run -d chrome

# Sur Windows Desktop
flutter run -d windows
```

## 📖 Utilisation

1. L'application affiche le nom actuel stocké sur la blockchain
2. Entrez un nouveau nom dans le champ de texte
3. Cliquez sur "Set Name" pour envoyer une transaction
4. Attendez la confirmation (quelques secondes)
5. Le nouveau nom s'affiche automatiquement

## 🔐 Smart Contract

Le contrat `HelloWorld.sol` permet de :
- Stocker une variable string `yourName`
- Lire cette variable (fonction publique)
- Modifier cette variable via `setName()`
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

## ⚙️ Configuration

### Ganache (blockchain locale)

- Port : 7545
- Network ID : 5777
- Chain ID : 1337

### Truffle

Configuration dans `truffle-config.js` :
```javascript
networks: {
  development: {
    host: "127.0.0.1",
    port: 7545,
    network_id: "*",
  },
}
```

## 🧪 Tests
```bash
# Tester le smart contract
truffle test

# Tester l'application Flutter
flutter test
```

## 🐛 Problèmes courants

### Erreur de connexion à Ganache
- Vérifiez que Ganache est lancé
- Vérifiez le port (7545)
- Pour Android : utilisez `10.0.2.2` au lieu de `127.0.0.1`

### Erreur de signature de transaction
- Vérifiez que la clé privée est correcte
- Vérifiez le chainId (1337 pour Ganache)

### CORS Error (sur Web)
```bash
ganache --port 7545 --host 0.0.0.0 --cors.origin "*"
```

## 📚 Ressources

- [Documentation Flutter](https://flutter.dev/docs)
- [Documentation Truffle](https://trufflesuite.com/docs/)
- [Web3dart Package](https://pub.dev/packages/web3dart)
- [Solidity Documentation](https://docs.soliditylang.org/)

## 👨‍💻 Auteur

Développé dans le cadre du TP 8 - Blockchain et Applications décentralisées  
Faculté des sciences d'Agadir - Centre d'Excellence IT

## 📄 Licence

Ce projet est sous licence MIT.

---

⭐ Si ce projet vous a aidé, n'hésitez pas à mettre une étoile !