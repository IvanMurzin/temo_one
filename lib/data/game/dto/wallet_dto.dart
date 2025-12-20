import "package:freezed_annotation/freezed_annotation.dart";

part "wallet_dto.freezed.dart";
part "wallet_dto.g.dart";

@freezed
abstract class WalletDto with _$WalletDto {
  const factory WalletDto({@Default(0) int softCurrency}) = _WalletDto;

  factory WalletDto.fromJson(Map<String, dynamic> json) => _$WalletDtoFromJson(json);
}
