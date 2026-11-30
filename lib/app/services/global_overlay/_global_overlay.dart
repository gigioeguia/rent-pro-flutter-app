import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../i18n/strings.g.dart';
import '../../data/repositories/repositories.dart';
import '../../routes/app_routes.gr.dart';
import '../../widgets/widgets.dart';

class GlobalOverlayService {
  GlobalOverlayService(this.ref) {
    _registerAuthListener();
  }

  final Ref ref;

  BuildContext? _context;
  bool _connectivityRegistered = false;

  BuildContext get context {
    final c = _context;
    if (c == null) {
      throw StateError(
        'Global context is not set. Please set it before accessing.',
      );
    }
    return c;
  }

  void setContext(BuildContext context) {
    _context = context;
    if (!_connectivityRegistered) {
      _connectivityRegistered = true;
      unawaited(_registerConnectionChecker());
    }
  }

  bool _isRevoking = false;

  void _registerAuthListener() {
    ref
        .read(httpDioClientProvider)
        .restClient
        .interceptors
        .add(
          AuthListener(
            onRevoke: (failedToken) async {
              final _currentToken = ref.read(httpDioClientProvider).token;
              if (failedToken != null && _currentToken != null && failedToken != _currentToken) {
                return;
              }

              if (_isRevoking) return;
              _isRevoking = true;
              try {
                final _wasAuthRoute = context.router.currentPath.startsWith('/auth/');

                try {
                  await ref.read(httpDioClientProvider).clearToken();
                  await ref
                      .read(httpDioClientProvider)
                      .secureStorage
                      .delete(
                        SecureStorageService.userEmail,
                      );
                  await ref
                      .read(httpDioClientProvider)
                      .secureStorage
                      .delete(
                        SecureStorageService.userPassword,
                      );
                } catch (e) {
                  debugPrint('Secure storage cleanup failed during revoke: $e');
                }
                try {
                  ref.read(userRepositoryProvider.notifier).clearUser();
                } catch (_) {}

                if (_wasAuthRoute) return;

                if (!context.mounted) return;

                final _result = await showDialog(
                  context: context,
                  barrierDismissible: false,
                  builder: (popContext) {
                    return PopScope(
                      canPop: false,
                      child: InfoDialog.info(
                        title: context.t.prompt.sessionExpired.title,
                        description: context.t.prompt.sessionExpired.message,
                        buttonText: context.t.prompt.sessionExpired.action,
                        iconType: InfoDialogIconType.splashError,
                        onPressed: () {
                          Navigator.of(popContext).pop();
                          context.router.replaceAll([
                            const PageRouteInfo(
                              'auth',
                              initialChildren: [SignInRoute()],
                            ),
                          ]);
                        },
                      ),
                    );
                  },
                );
                debugPrint(_result.toString());
              } finally {
                _isRevoking = false;
              }
            },
          ),
        );
  }

  late final Connectivity _connectivity = Connectivity();
  StreamSubscription<List<ConnectivityResult>>? _streamSubscription;
  Future<void> _registerConnectionChecker() async {
    await _checkAndShowDialog(await _connectivity.checkConnectivity());
    _streamSubscription = _connectivity.onConnectivityChanged.listen(
      _checkAndShowDialog,
    );
  }

  Future<void> _checkAndShowDialog(List<ConnectivityResult> result) async {
    if (result.contains(ConnectivityResult.none)) {
      await _showNoInternetDialog();
    } else {
      _closeOverlay();
    }
  }

  Future<void> _showNoInternetDialog() async {
    _closeOverlay();

    await showDialog(
      barrierDismissible: false,
      context: context,
      builder: (popContext) {
        return PopScope(
          canPop: false,
          child: NoInternetDialog(
            onTryAgain: () async {
              _closeOverlay();
              final result = await _connectivity.checkConnectivity();
              await _checkAndShowDialog(result);
            },
          ),
        );
      },
    );
  }

  void _closeOverlay() {
    while (Navigator.of(context).canPop()) {
      Navigator.of(context).pop();
    }
  }

  void dispose() {
    _streamSubscription?.cancel();
  }
}

final globalOverlayService = Provider<GlobalOverlayService>((ref) {
  final service = GlobalOverlayService(ref);
  ref.onDispose(service.dispose);
  return service;
});
