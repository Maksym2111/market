// mini_browser_page.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:market/presentation/pages/mini_browser/bloc/browser_bloc.dart';
import 'package:market/presentation/pages/mini_browser/bloc/browser_event.dart';
import 'package:market/presentation/pages/mini_browser/bloc/browser_state.dart';
import 'package:webview_flutter/webview_flutter.dart';

class MiniBrowserPage extends StatelessWidget {
  const MiniBrowserPage({super.key});

  @override
  Widget build(BuildContext context) {
    final bloc = GetIt.instance<BrowserBloc>();
    return BlocProvider(
      create: (_) => bloc..add(BrowserStarted("https://www.google.com")),
      child: const _MiniBrowserView(),
    );
  }
}

class _MiniBrowserView extends StatelessWidget {
  const _MiniBrowserView();

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<BrowserBloc>();

    return BlocBuilder<BrowserBloc, BrowserState>(
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(
            title: const Text("Mini Browser"),
            actions: [
              if (state.isLoading)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Center(
                    child: SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(
                        value: state.progress,
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
            ],
          ),
          body: state.hasError
              ? Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text("Не удалось загрузить"),
                      const SizedBox(height: 8),
                      ElevatedButton(
                        onPressed: () => bloc.add(BrowserReload()), // перезапуск
                        child: const Text("Повторить"),
                      ),
                    ],
                  ),
                )
              : WebViewWidget(controller: bloc.controller),
          bottomNavigationBar: BottomAppBar(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                IconButton(
                  icon: const Icon(Icons.arrow_back),
                  onPressed: () => bloc.add(BrowserBack()),
                ),
                IconButton(
                  icon: const Icon(Icons.arrow_forward),
                  onPressed: () => bloc.add(BrowserForward()),
                ),
                IconButton(
                  icon: const Icon(Icons.refresh),
                  onPressed: () => bloc.add(BrowserReload()),
                ),
                IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
