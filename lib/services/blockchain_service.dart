import 'package:http/http.dart';
import 'package:web3dart/web3dart.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter/services.dart' show rootBundle;

class BlockchainService {
  final Web3Client _client;
  final DeployedContract _contract;

  late final ContractFunction registerTouristFn;
  late final ContractFunction updateEmergencyContactFn;
  late final ContractFunction triggerSOSFn;
  late final ContractFunction logGeofenceFn;
  late final ContractFunction getTouristFn;
  late final ContractFunction isRegisteredFn;
  late final ContractFunction getMyGeofenceLogsFn;
  late final ContractFunction getGeofenceLogsFn;

  BlockchainService._(this._client, this._contract) {
    registerTouristFn = _contract.function('registerTourist');
    updateEmergencyContactFn = _contract.function('updateEmergencyContact');
    triggerSOSFn = _contract.function('triggerSOS');
    logGeofenceFn = _contract.function('logGeofence');
    getTouristFn = _contract.function('getTourist');
    isRegisteredFn = _contract.function('isRegistered');
    getMyGeofenceLogsFn = _contract.function('getMyGeofenceLogs');
    getGeofenceLogsFn = _contract.function('getGeofenceLogs');
  }

  static Future<BlockchainService> init() async {
    final rpcUrl = dotenv.env['ALCHEMY_MUMBAI_URL']!;
    final contractAddress = dotenv.env['CONTRACT_ADDRESS']!;
    final httpClient = Client();
    final web3 = Web3Client(rpcUrl, httpClient);

    final abiJson =
        await rootBundle.loadString('assets/abi/TouristRegistry.json');
    final contract = DeployedContract(
      ContractAbi.fromJson(abiJson, 'TouristRegistry'),
      EthereumAddress.fromHex(contractAddress),
    );

    return BlockchainService._(
      web3, contract);
  }

  // Writes (need signer Credentials)
  Future<String> registerTourist({
    required String name,
    required String emergencyContact,
    required Credentials signer,
  }) async {
    return _client.sendTransaction(
      signer,
      Transaction.callContract(
        contract: _contract,
        function: registerTouristFn,
        parameters: [name, emergencyContact],
        from: signer.address,
      ),
      chainId: 80001,
    );
  }

  Future<String> updateEmergencyContact({
    required String newContact,
    required Credentials signer,
  }) async {
    return _client.sendTransaction(
      signer,
      Transaction.callContract(
        contract: _contract,
        function: updateEmergencyContactFn,
        parameters: [newContact],
        from: signer.address,
      ),
      chainId: 80001,
    );
  }

  Future<String> triggerSOS({
    required String message,
    required String lat,
    required String lng,
    required Credentials signer,
  }) async {
    return _client.sendTransaction(
      signer,
      Transaction.callContract(
        contract: _contract,
        function: triggerSOSFn,
        parameters: [message, lat, lng],
        from: signer.address,
      ),
      chainId: 80001,
    );
  }

  Future<String> logGeofence({
    required String placeId,
    required bool entered,
    required String lat,
    required String lng,
    required Credentials signer,
  }) async {
    return _client.sendTransaction(
      signer,
      Transaction.callContract(
        contract: _contract,
        function: logGeofenceFn,
        parameters: [placeId, entered, lat, lng],
        from: signer.address,
      ),
      chainId: 80001,
    );
  }

  // Reads
  Future<bool> isRegistered(EthereumAddress user) async {
    final r = await _client
        .call(contract: _contract, function: isRegisteredFn, params: [user]);
    return r.first as bool;
  }

  Future<Map<String, dynamic>> getTourist(EthereumAddress user) async {
    final r = await _client
        .call(contract: _contract, function: getTouristFn, params: [user]);
    return {
      'name': r[0] as String,
      'emergencyContact': r[1] as String,
      'registeredAt': (r[2] as BigInt).toInt(),
      'isRegistered': r[3] as bool,
    };
  }

  Future<List<Map<String, dynamic>>> getMyGeofenceLogs(
      EthereumAddress caller) async {
    final r = await _client.call(
        contract: _contract,
        function: getMyGeofenceLogsFn,
        params: [],
        sender: caller);
    return _mapLogs(r.first as List);
  }

  Future<List<Map<String, dynamic>>> getGeofenceLogs(
      EthereumAddress user) async {
    final r = await _client
        .call(contract: _contract, function: getGeofenceLogsFn, params: [user]);
    return _mapLogs(r.first as List);
  }

  List<Map<String, dynamic>> _mapLogs(List<dynamic> items) {
    return items.map((e) {
      final entry = e as dynamic;
      return {
        'tourist': (entry[0] as EthereumAddress).hex,
        'placeId': entry[1] as String,
        'entered': entry[2] as bool,
        'lat': entry[3] as String,
        'lng': entry[4] as String,
        'timestamp': (entry[5] as BigInt).toInt(),
      };
    }).toList();
  }
}
