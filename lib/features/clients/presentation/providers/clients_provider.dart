import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/client.dart';

/// Mantém a lista de clientes do CRM em memória.
///
/// Substitua por um `ClientRepository` quando o backend for integrado — a
/// interface pública (add/update/remove) permanece a mesma.
class ClientsNotifier extends Notifier<List<Client>> {
  @override
  List<Client> build() => [];

  void add(Client client) => state = [client, ...state];

  void update(Client client) => state = [
        for (final c in state)
          if (c.id == client.id) client else c,
      ];

  void remove(String id) => state = state.where((c) => c.id != id).toList();
}

final clientsProvider =
    NotifierProvider<ClientsNotifier, List<Client>>(ClientsNotifier.new);
