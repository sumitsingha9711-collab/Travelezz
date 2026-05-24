import 'package:flutter/foundation.dart';
import 'package:walletconnect_dart/walletconnect_dart.dart';
import 'package:web3dart/web3dart.dart';

class WalletConnector {
  final WalletConnect connector = WalletConnect(
    bridge: 'https://bridge.walletconnect.org',
    clientMeta: const PeerMeta(
      name: 'Travezz',
      description: 'Tourist safety dApp',
      url: 'https://example.com',
      icons: ['https://example.com/icon.png'],
    ),
  );

  SessionStatus? session;
  EthereumWalletConnectProvider? provider;

  Future<void> connect() async {
    if (!connector.connected) {
      session = await connector.createSession(
        onDisplayUri: (uri) {
          debugPrint('WalletConnect URI: $uri');
        },
      );
      provider = EthereumWalletConnectProvider(connector);
    }
  }

  bool get isConnected => connector.connected;

  // For now, return an unsupported error to avoid relying on a missing helper class.
  // Use a PRIVATE_KEY with web3dart's EthPrivateKey or send via provider directly.
  Future<Credentials> getCredentials() async {
    throw UnsupportedError(
        'Use EthPrivateKey.fromHex(PRIVATE_KEY) for signing, or implement a WalletConnect Credentials wrapper.');
  }

  Future<EthereumAddress> getAddress() async {
    if (session == null) {
      throw Exception('No session');
    }
    return EthereumAddress.fromHex(session!.accounts.first);
  }
}
