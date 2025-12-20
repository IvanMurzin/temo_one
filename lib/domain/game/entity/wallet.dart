import "package:freezed_annotation/freezed_annotation.dart";

part "wallet.freezed.dart";

@freezed
abstract class Wallet with _$Wallet {
  const Wallet._();

  const factory Wallet({@Default(0) int softCurrency}) = _Wallet;
}
