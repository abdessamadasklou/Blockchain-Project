import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart';
import 'package:web3dart/web3dart.dart';
import 'package:web_socket_channel/io.dart';

class ContractLinking extends ChangeNotifier {
  final String _rpcUrl = "http://10.0.2.2:7545";
  final String _wsUrl = "ws://10.0.2.2:7545/";
  
  // ⚠️ REMPLACEZ PAR VOTRE CLÉ PRIVÉE DE GANACHE (sans le 0x)
  final String _privateKey = "0x019c7aeead9ef9a8788ff7038572a9853842525e0d1b824b43160347882a168a";
  
  late Web3Client _client;
  bool isLoading = true;
  late String _abiCode;
  late EthereumAddress _contractAddress;
  late Credentials _credentials;
  late DeployedContract _contract;
  late ContractFunction _yourName;
  late ContractFunction _setName;
  String deployedName = "Loading...";
  
  ContractLinking() {
    initialSetup();
  }
  
  initialSetup() async {
    try {
      print("🔄 Connexion à Ganache...");
      
      _client = Web3Client(
        _rpcUrl, 
        Client(),
        socketConnector: () {
          return IOWebSocketChannel.connect(_wsUrl).cast<String>();
        }
      );
      
      print("📄 Chargement de l'ABI...");
      await getAbi();
      
      print("🔑 Chargement des credentials...");
      await getCredentials();
      
      print("📜 Récupération du contrat déployé...");
      await getDeployedContract();
      
      print("✅ Initialisation réussie !");
    } catch (e) {
      print("❌ ERREUR lors de l'initialisation : $e");
      deployedName = "Error";
      isLoading = false;
      notifyListeners();
    }
  }
  
  Future<void> getAbi() async {
    try {
      String abiStringFile = await rootBundle.loadString("src/artifacts/HelloWorld.json");
      var jsonAbi = jsonDecode(abiStringFile);
      _abiCode = jsonEncode(jsonAbi["abi"]);
      _contractAddress = EthereumAddress.fromHex(jsonAbi["networks"]["5777"]["address"]);
      print("✅ Adresse du contrat : $_contractAddress");
    } catch (e) {
      print("❌ ERREUR getAbi : $e");
      rethrow;
    }
  }
  
  Future<void> getCredentials() async {
    try {
      _credentials = EthPrivateKey.fromHex(_privateKey);
      final address = await _credentials.extractAddress();
      print("✅ Adresse du compte : $address");
    } catch (e) {
      print("❌ ERREUR getCredentials : $e");
      rethrow;
    }
  }
  
  Future<void> getDeployedContract() async {
    try {
      _contract = DeployedContract(
        ContractAbi.fromJson(_abiCode, "HelloWorld"), 
        _contractAddress
      );
      
      _yourName = _contract.function("yourName");
      _setName = _contract.function("setName");
      
      print("✅ Contrat chargé");
      await getName();
    } catch (e) {
      print("❌ ERREUR getDeployedContract : $e");
      rethrow;
    }
  }
  
  Future<void> getName() async {
    try {
      print("📖 Lecture du nom actuel...");
      
      var currentName = await _client.call(
        contract: _contract, 
        function: _yourName, 
        params: []
      );
      
      deployedName = currentName[0] as String;
      print("✅ Nom récupéré : $deployedName");
      
      isLoading = false;
      notifyListeners();
    } catch (e) {
      print("❌ ERREUR getName : $e");
      deployedName = "Error reading name";
      isLoading = false;
      notifyListeners();
    }
  }
  
  Future<void> setName(String nameToSet) async {
    if (nameToSet.trim().isEmpty) {
      print("⚠️ Nom vide, opération annulée");
      return;
    }
    
    try {
      print("📝 Définition du nom : $nameToSet");
      isLoading = true;
      notifyListeners();
      
      // Récupérer le chainId du réseau
      final networkId = await _client.getNetworkId();
      print("🌐 Network ID: $networkId");
      
      // Envoi de la transaction avec chainId explicite
      final transaction = Transaction.callContract(
        contract: _contract,
        function: _setName,
        parameters: [nameToSet],
      );
      
      print("📤 Envoi de la transaction...");
      final txHash = await _client.sendTransaction(
        _credentials,
        transaction,
        chainId: 1337, // ChainId pour Ganache
      );
      
      print("✅ Transaction envoyée : $txHash");
      print("⏳ Attente de confirmation...");
      
      // Attendre quelques secondes que la transaction soit minée
      await Future.delayed(Duration(seconds: 3));
      
      // Récupérer le nouveau nom
      await getName();
      
      print("✅ Nom mis à jour avec succès !");
    } catch (e) {
      print("❌ ERREUR setName : $e");
      print("❌ Type d'erreur : ${e.runtimeType}");
      
      isLoading = false;
      deployedName = "Error setting name";
      notifyListeners();
    }
  }
  
  @override
  void dispose() {
    _client.dispose();
    super.dispose();
  }
}