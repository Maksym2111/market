import 'package:bloc/bloc.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'browser_event.dart';
import 'browser_state.dart';

class BrowserBloc extends Bloc<BrowserEvent, BrowserState> {
  final WebViewController controller;

  BrowserBloc(this.controller) : super(const BrowserState()) {
    on<BrowserStarted>(_onStarted);
    on<BrowserProgressChanged>(_onProgressChanged);
    on<BrowserPageStarted>(_onPageStarted);
    on<BrowserPageFinished>(_onPageFinished);
    on<BrowserError>(_onError);
    on<BrowserReload>(_onReload);
    on<BrowserBack>(_onBack);
    on<BrowserForward>(_onForward);
  }

  void _onStarted(BrowserStarted event, Emitter<BrowserState> emit) {
    controller
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (p) => add(BrowserProgressChanged(p)),
          onPageStarted: (_) => add(BrowserPageStarted()),
          onPageFinished: (_) => add(BrowserPageFinished()),
          onWebResourceError: (_) => add(BrowserError()),
        ),
      )
      ..loadRequest(Uri.parse(event.url));
  }

  void _onProgressChanged(BrowserProgressChanged event, Emitter<BrowserState> emit) {
    emit(BrowserState(
      progress: event.progress / 100,
      isLoading: event.progress < 100,
      hasError: false,
    ));
  }

  void _onPageStarted(BrowserPageStarted event, Emitter<BrowserState> emit) {
    emit(BrowserState(
      isLoading: true,
      hasError: false,
      progress: state.progress,
    ));
  }

  void _onPageFinished(BrowserPageFinished event, Emitter<BrowserState> emit) {
    emit(BrowserState(
      isLoading: false,
      hasError: false,
      progress: state.progress,
    ));
  }

  void _onError(BrowserError event, Emitter<BrowserState> emit) {
    emit(BrowserState(
      isLoading: false,
      hasError: true,
      progress: state.progress,
    ));
  }

  void _onReload(BrowserReload event, Emitter<BrowserState> emit) {
    controller.reload();
  }

  void _onBack(BrowserBack event, Emitter<BrowserState> emit) async {
    if (await controller.canGoBack()) controller.goBack();
  }

  void _onForward(BrowserForward event, Emitter<BrowserState> emit) async {
    if (await controller.canGoForward()) controller.goForward();
  }
}
