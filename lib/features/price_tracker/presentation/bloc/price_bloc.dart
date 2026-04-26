import 'dart:developer';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hypurr/core/use_case.dart';
import 'package:hypurr/features/price_tracker/domain/entities/prices.dart';
import 'package:hypurr/features/price_tracker/domain/usecases/subscribe_to_stream.dart';

part 'price_events.dart';
part 'price_states.dart';

final class PriceBloc extends Bloc<PriceEvent, PriceState> {
  final SubscribeToStream _subscribeToPriceStream;
  // final UnsubscribeToStream _unsubscribeToPriceStream = UnsubscribeToStream();

  PriceBloc(this._subscribeToPriceStream) : super(InitialPriceState()) {
    on<SubscribeToPriceStream>(_onSubscribe);
    on<UnsubscribeToPriceStream>(_onUnsubscribe);
  }

  Future<void> _onSubscribe(
    SubscribeToPriceStream event,
    Emitter<PriceState> emit,
  ) async {
    emit(StartingPriceStream());

    final result = _subscribeToPriceStream.call(NoParams());

    result.fold(
      (err) {
        log("Error subscribing to stream: $err");
      },
      (res) {
        emit(PriceStreamActive(res));
        log("Stream subscribed $res");
      },
    );
  }

  Future<void> _onUnsubscribe(
    UnsubscribeToPriceStream event,
    Emitter<PriceState> emit,
  ) async {
    emit(StoppingPriceStream());

    emit(PriceStreamClosed());
  }
}
