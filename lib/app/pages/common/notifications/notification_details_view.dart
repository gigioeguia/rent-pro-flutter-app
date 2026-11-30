import 'package:auto_route/auto_route.dart';
import 'package:fdevs_fitkit/fdevs_fitkit.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/core.dart';
import '../../../data/repositories/repositories.dart';
import '../../../widgets/widgets.dart';

@RoutePage()
class NotificationDetailsView extends ConsumerStatefulWidget {
  const NotificationDetailsView({
    super.key,
    required this.notification,
  });

  final UserNotification notification;

  /// Resuelve el mensaje de la notificación según el rol del usuario.
  static String? resolveMessage(UserNotification notification, bool isTenant) {
    return isTenant ? notification.data?.tenantMsg : notification.data?.landlordMsg;
  }

  @override
  ConsumerState<NotificationDetailsView> createState() =>
      _NotificationDetailsViewState();
}

class _NotificationDetailsViewState
    extends ConsumerState<NotificationDetailsView> {
  @override
  void initState() {
    super.initState();
    final _notification = widget.notification;
    if (_notification.isUnread && _notification.id != null) {
      // Marcado silencioso: no bloquea la lectura del mensaje.
      Future.microtask(() async {
        final _result = await ref
            .read(commonRepoProvider)
            .markNotificationAsRead(_notification.id!);
        if (_result.isSuccess && mounted) {
          ref.invalidate(notificationList);
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(userRepositoryProvider).valueOrNull;
    final isTenant = user?.role?.trim().toLowerCase() == 'tenant';
    final message = NotificationDetailsView.resolveMessage(
          widget.notification,
          isTenant,
        ) ??
        'N/A';

    return Scaffold(
      appBar: CustomAppBar(
        automaticallyImplyLeading: false,
        leading: const BackButton(),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              message,
              style: Theme.of(context)
                  .textTheme
                  .titleMedium
                  ?.copyWith(fontWeight: FontWeight.w500, fontSize: 18),
            ),
            Text(
              widget.notification.createdAt?.formatDate(
                    pattern: 'dd MMM, yyyy - hh:mm a',
                  ) ??
                  'N/A',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w500,
                    color: Theme.of(context).colorScheme.secondary,
                  ),
            ),
          ],
        ),
      ),
      body: ScaffoldBodyWrapper(
        body: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(24.0.fW),
            child: Text(
              message,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
          ),
        ),
      ),
    );
  }
}