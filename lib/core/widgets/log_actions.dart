import 'package:material_ui/material_ui.dart';
import 'package:nurtory/l10n/l10n.dart';

enum LogAction { share, edit, delete }

/// The menu at the end of a log in the history.
class LogMenu extends StatelessWidget {
  const new({required this.onSelected, super.key});

  final ValueChanged<LogAction> onSelected;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final error = Theme.of(context).colorScheme.error;
    PopupMenuItem<LogAction> item(
      LogAction action,
      IconData icon,
      String label, [
      Color? color,
    ]) => PopupMenuItem(
      value: action,
      child: ListTile(
        leading: Icon(icon, color: color),
        title: Text(label, style: TextStyle(color: color)),
        contentPadding: EdgeInsets.zero,
      ),
    );

    return PopupMenuButton<LogAction>(
      tooltip: l10n.logActions,
      icon: const Icon(Icons.more_vert),
      onSelected: onSelected,
      itemBuilder: (_) => [
        item(LogAction.share, Icons.share_outlined, l10n.logShare),
        item(LogAction.edit, Icons.edit_outlined, l10n.logEdit),
        item(LogAction.delete, Icons.delete_outline, l10n.logDelete, error),
      ],
    );
  }
}

/// Asks before a log is deleted for good. True when the user agreed.
Future<bool> confirmDelete(BuildContext context) async {
  final l10n = context.l10n;
  final agreed = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(l10n.logDeleteTitle),
      content: Text(l10n.logDeleteBody),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: Text(l10n.cancel),
        ),
        TextButton(
          style: TextButton.styleFrom(
            foregroundColor: Theme.of(context).colorScheme.error,
          ),
          onPressed: () => Navigator.pop(context, true),
          child: Text(l10n.logDelete),
        ),
      ],
    ),
  );
  return agreed ?? false;
}
