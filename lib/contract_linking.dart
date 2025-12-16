import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart';
import 'package:web3dart/web3dart.dart';
import 'package:web_socket_channel/io.dart';

class ContractLinking extends ChangeNotifier {
  final String _rpcUrl = "http://10.0.2.2:7545";
  final String _wsUrl = "ws://10.0.2.2:7545/";
  final String _privateKey = "0xd114a102215d91bb376b846a06547de1936c9baa7fe79ead1a0338257ecde3ea"; // Replace with your private key from Ganache
  
  late Web3Client _client;
  bool isLoading = true;
  String? errorMessage;
  late String _abiCode;
  late EthereumAddress _contractAddress;
  late Credentials _credentials;
  late DeployedContract _contract;
  late ContractFunction _yourName;
  late ContractFunction _setName;
  late String deployedName;

  ContractLinking() {
    initialSetup();
  }

  initialSetup() async {
    try {
      print("[v0] Starting initial setup...");
      
      // Establish a connection to the ethereum rpc node
      _client = Web3Client(_rpcUrl, Client(), socketConnector: () {
        return IOWebSocketChannel.connect(_wsUrl).cast<String>();
      });
      print("[v0] Web3 client created successfully");
      
      await getAbi();
      print("[v0] ABI loaded successfully");
      
      await getCredentials();
      print("[v0] Credentials loaded successfully");
      
      await getDeployedContract();
      print("[v0] Contract deployed successfully");
    } catch (e) {
      print("[v0] Error during setup: $e");
      errorMessage = "Connection error: $e";
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> getAbi() async {
    try {
      String abiStringFile =
          await rootBundle.loadString("src/artifacts/HelloWorld.json");
      var jsonAbi = jsonDecode(abiStringFile);
      _abiCode = jsonEncode(jsonAbi["abi"]);
      _contractAddress =
          EthereumAddress.fromHex(jsonAbi["networks"]["5777"]["address"]);
      print("[v0] Contract address: ${_contractAddress.hex}");
    } catch (e) {
      print("[v0] Error loading ABI: $e");
      throw Exception("Failed to load contract ABI: $e");
    }
  }

  Future<void> getCredentials() async {
    try {
      _credentials = EthPrivateKey.fromHex(_privateKey);
      print("[v0] Credentials loaded");
    } catch (e) {
      print("[v0] Error loading credentials: $e");
      throw Exception("Failed to load credentials. Please check your private key.");
    }
  }

  Future<void> getDeployedContract() async {
    try {
      _contract = DeployedContract(
          ContractAbi.fromJson(_abiCode, "HelloWorld"), _contractAddress);
      _yourName = _contract.function("yourName");
      _setName = _contract.function("setName");
      print("[v0] Contract functions loaded");
      await getName();
    } catch (e) {
      print("[v0] Error deploying contract: $e");
      throw Exception("Failed to deploy contract: $e");
    }
  }

  getName() async {
    try {
      print("[v0] Getting current name from contract...");
      var currentName = await _client
          .call(contract: _contract, function: _yourName, params: []);
      deployedName = currentName[0];
      print("[v0] Current name: $deployedName");
      isLoading = false;
      errorMessage = null;
      notifyListeners();
    } catch (e) {
      print("[v0] Error getting name: $e");
      errorMessage = "Failed to get name from contract: $e";
      isLoading = false;
      notifyListeners();
    }
  }

  setName(String nameToSet) async {
    try {
      isLoading = true;
      notifyListeners();
      print("[v0] Setting name to: $nameToSet");
      await _client.sendTransaction(
          _credentials,
          Transaction.callContract(
              contract: _contract, function: _setName, parameters: [nameToSet]));
      print("[v0] Transaction sent successfully");
      await getName();
    } catch (e) {
      print("[v0] Error setting name: $e");
      errorMessage = "Failed to set name: $e";
      isLoading = false;
      notifyListeners();
    }
  }
}
