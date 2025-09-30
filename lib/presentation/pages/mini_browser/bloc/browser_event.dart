// browser_event.dart
import 'package:equatable/equatable.dart';

abstract class BrowserEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class BrowserStarted extends BrowserEvent {
  final String url;
  BrowserStarted(this.url);

  @override
  List<Object?> get props => [url];
}

class BrowserProgressChanged extends BrowserEvent {
  final int progress;
  BrowserProgressChanged(this.progress);

  @override
  List<Object?> get props => [progress];
}

class BrowserPageStarted extends BrowserEvent {}

class BrowserPageFinished extends BrowserEvent {}

class BrowserError extends BrowserEvent {}

class BrowserReload extends BrowserEvent {}

class BrowserBack extends BrowserEvent {}

class BrowserForward extends BrowserEvent {}
