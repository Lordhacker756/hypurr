part of 'price_bloc.dart';

sealed class PriceState {}

final class InitialPriceState extends PriceState {}

final class StartingPriceStream extends PriceState {}

final class StoppingPriceStream extends PriceState {}

final class PriceStreamActive extends PriceState {
  Stream<AllMids> priceStream;

  PriceStreamActive(this.priceStream);
}

final class PriceStreamClosed extends PriceState {}
