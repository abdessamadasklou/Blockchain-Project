import 'package:flutter/material.dart';
import 'package:hello_dapp/contract_linking.dart';
import 'package:provider/provider.dart';

class HelloUI extends StatelessWidget {
  const HelloUI({super.key});

  @override
  Widget build(BuildContext context) {
    var contractLink = Provider.of<ContractLinking>(context);
    TextEditingController yourNameController = TextEditingController();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Hello World !"),
        centerTitle: true,
        backgroundColor: Colors.cyan[400],
      ),
      body: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Center(
          child: contractLink.isLoading
              ? const CircularProgressIndicator()
              : contractLink.errorMessage != null
                  ? Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.error_outline,
                          color: Colors.red,
                          size: 60,
                        ),
                        const SizedBox(height: 20),
                        const Text(
                          "Connection Error",
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.red,
                          ),
                        ),
                        const SizedBox(height: 20),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 30),
                          child: Text(
                            contractLink.errorMessage!,
                            textAlign: TextAlign.center,
                            style: const TextStyle(fontSize: 16),
                          ),
                        ),
                        const SizedBox(height: 30),
                        const Text(
                          "Please check:",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 10),
                        const Text("1. Ganache is running on port 7545"),
                        const Text("2. Contract is deployed (truffle migrate)"),
                        const Text("3. Private key is correctly set"),
                        const Text("4. Network ID is 5777"),
                        const SizedBox(height: 20),
                        ElevatedButton(
                          onPressed: () {
                            contractLink.initialSetup();
                          },
                          child: const Text("Retry Connection"),
                        ),
                      ],
                    )
                  : SingleChildScrollView(
                      child: Form(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Text(
                                  "Hello ",
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold, fontSize: 52),
                                ),
                                Text(
                                  contractLink.deployedName,
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 52,
                                      color: Colors.tealAccent),
                                ),
                              ],
                            ),
                            Padding(
                              padding: const EdgeInsets.only(top: 29),
                              child: TextFormField(
                                controller: yourNameController,
                                decoration: const InputDecoration(
                                    border: OutlineInputBorder(),
                                    labelText: "Your Name",
                                    hintText: "What is your name ?",
                                    icon: Icon(Icons.drive_file_rename_outline)),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(top: 30),
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.green,
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 40, vertical: 15),
                                ),
                                onPressed: () {
                                  if (yourNameController.text.isNotEmpty) {
                                    contractLink.setName(yourNameController.text);
                                    yourNameController.clear();
                                  }
                                },
                                child: const Text(
                                  'Set Name',
                                  style: TextStyle(fontSize: 30, color: Colors.white),
                                ),
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
        ),
      ),
    );
  }
}
