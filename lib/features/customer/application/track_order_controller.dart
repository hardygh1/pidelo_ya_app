import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../shared/mock/repository_providers.dart';
import '../../../shared/models/order.dart';

class TrackOrderState {
  const TrackOrderState({
    this.query = '',
    this.result = const AsyncValue.data(null),
    this.searched = false,
  });

  final String query;
  final AsyncValue<Order?> result;
  final bool searched;

  TrackOrderState copyWith({String? query, AsyncValue<Order?>? result, bool? searched}) =>
      TrackOrderState(
        query: query ?? this.query,
        result: result ?? this.result,
        searched: searched ?? this.searched,
      );
}

/// Backs the "Consultar Pedido" screen reachable from the welcome screen.
class TrackOrderController extends Notifier<TrackOrderState> {
  @override
  TrackOrderState build() => const TrackOrderState();

  void setQuery(String value) => state = state.copyWith(query: value);

  Future<void> search() async {
    final number = int.tryParse(state.query.trim());
    state = state.copyWith(searched: true, result: const AsyncValue.loading());

    if (number == null) {
      state = state.copyWith(result: const AsyncValue.data(null));
      return;
    }

    final repository = ref.read(orderRepositoryProvider);
    final result = await AsyncValue.guard(() => repository.getOrderByNumber(number));
    state = state.copyWith(result: result);
  }
}

final trackOrderControllerProvider = NotifierProvider<TrackOrderController, TrackOrderState>(
  TrackOrderController.new,
);
