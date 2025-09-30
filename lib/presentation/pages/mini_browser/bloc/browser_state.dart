// browser_state.dart
import 'package:equatable/equatable.dart';

class BrowserState extends Equatable {
  final bool isLoading;
  final bool hasError;
  final double progress;

  const BrowserState({
    this.isLoading = false,
    this.hasError = false,
    this.progress = 0.0,
  });

  BrowserState copyWith({
    bool? isLoading,
    bool? hasError,
    double? progress,
  }) {
    return BrowserState(
      isLoading: isLoading ?? this.isLoading,
      hasError: hasError ?? this.hasError,
      progress: progress ?? this.progress,
    );
  }

  @override
  List<Object?> get props => [isLoading, hasError, progress];
}
