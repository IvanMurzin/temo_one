import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:temo_one/presentation/game/bloc/game_cubit.dart";
import "package:temo_one/presentation/game/bloc/game_state.dart";

/// Compact wallet display showing soft currency (and placeholder for hard currency).
/// Uses BlocSelector to only rebuild when wallet balances change.
class WalletChip extends StatelessWidget {
  const WalletChip({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocSelector<GameCubit, GameCubitState, _WalletData?>(
      selector: (state) {
        return state.maybeMap(
          ready: (state) {
            final gameState = state.gameState;
            return _WalletData(
              soft: gameState.wallet.softCurrency,
              hard: 0, // Placeholder for future hard currency
            );
          },
          orElse: () => null,
        );
      },
      builder: (context, walletData) {
        if (walletData == null) return const SizedBox.shrink();

        return _WalletChipContent(soft: walletData.soft, hard: walletData.hard);
      },
    );
  }
}

class _WalletData {
  final int soft;
  final int hard;

  _WalletData({required this.soft, required this.hard});

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is _WalletData &&
          runtimeType == other.runtimeType &&
          soft == other.soft &&
          hard == other.hard;

  @override
  int get hashCode => soft.hashCode ^ hard.hashCode;
}

class _WalletChipContent extends StatelessWidget {
  const _WalletChipContent({required this.soft, required this.hard});

  final int soft;
  final int hard;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            colorScheme.primaryContainer.withValues(alpha: 0.7),
            colorScheme.primaryContainer.withValues(alpha: 0.4),
          ],
        ),
        borderRadius: BorderRadius.circular(16.0),
        boxShadow: [
          BoxShadow(
            color: colorScheme.primary.withValues(alpha: 0.2),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Section 1: Icon + Value (Soft currency)
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.monetization_on_rounded, size: 18.0, color: colorScheme.primary),
              const SizedBox(width: 6.0),
              Text(
                _formatNumber(soft),
                style: TextStyle(
                  fontSize: 16.0,
                  fontWeight: FontWeight.w800,
                  color: colorScheme.onPrimaryContainer,
                  letterSpacing: 0.5,
                ),
              ),
            ],
          ),
          // Section 2: Icon + Value
          const SizedBox(width: 12.0),
          Container(
            width: 1,
            height: 20,
            color: colorScheme.onPrimaryContainer.withValues(alpha: 0.3),
          ),
          const SizedBox(width: 12.0),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.diamond_rounded, size: 18.0, color: colorScheme.secondary),
              const SizedBox(width: 6.0),
              Text(
                _formatNumber(hard),
                style: TextStyle(
                  fontSize: 16.0,
                  fontWeight: FontWeight.w800,
                  color: colorScheme.onSecondaryContainer,
                  letterSpacing: 0.5,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  String _formatNumber(int value) {
    if (value >= 1000000) {
      return "${(value / 1000000).toStringAsFixed(1)}M";
    } else if (value >= 1000) {
      return "${(value / 1000).toStringAsFixed(1)}K";
    }
    return value.toString();
  }
}
