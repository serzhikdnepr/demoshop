import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:test_shop/app/di/injector.dart';
import 'package:test_shop/features/web_browser/presentation/cubit/web_browser_cubit.dart';
import 'package:test_shop/features/web_browser/presentation/cubit/web_browser_state.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../../../../generated/l10n.dart';

class WebBrowserPage extends StatelessWidget {
  const WebBrowserPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<WebBrowserCubit>(),
      child: Scaffold(
        appBar: AppBar(
          title: Text(S.of(context).browserTitle),
          actions: [
            IconButton(
              icon: const Icon(Icons.close),
              onPressed: () => context.pop(),
            ),
          ],
        ),
        body: BlocBuilder<WebBrowserCubit, WebBrowserState>(
          builder: (context, state) {
            final cubit = context.read<WebBrowserCubit>();
            return Column(
              children: [
                if (state is WebBrowserLoading)
                  LinearProgressIndicator(value: state.progress / 100),
                if (state is WebBrowserError)
                  Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(state.message),
                        ElevatedButton(
                          onPressed: () => cubit.reload(),
                          child: Text(S.of(context).retry),
                        )
                      ],
                    ),
                  ),
                Expanded(
                  child: WebViewWidget(controller: cubit.controller),
                ),
              ],
            );
          },
        ),
        bottomNavigationBar: BlocBuilder<WebBrowserCubit, WebBrowserState>(
          builder: (context, state) {
            final cubit = context.read<WebBrowserCubit>();
            return BottomAppBar(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: <Widget>[
                  IconButton(
                    icon: const Icon(Icons.arrow_back),
                    onPressed: () => cubit.goBack(),
                  ),
                  IconButton(
                    icon: const Icon(Icons.arrow_forward),
                    onPressed: () => cubit.goForward(),
                  ),
                  IconButton(
                    icon: const Icon(Icons.refresh),
                    onPressed: () => cubit.reload(),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
