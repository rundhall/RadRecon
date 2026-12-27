import 'package:flutter/material.dart';

/// Egy gomb az alsó sávban: kis ikon, alatta rövid felirat.
class BottomAction {
  const BottomAction({
    required this.icon,
    required this.label,
    required this.onTap,
    this.color,
    this.tooltip,
  });

  final IconData icon;
  final String label;

  /// `null`: a gomb nem nyomható.
  final VoidCallback? onTap;

  /// Kiemelő szín (például a fő művelet), alapból a téma színe.
  final Color? color;

  /// Hosszabb leírás hosszú nyomásra (és a képernyőolvasónak); alapból a
  /// felirat.
  final String? tooltip;
}

/// Alsó műveletsáv egyforma széles, feliratos gombokkal. Nem lapfül: minden
/// gomb egy képernyőt nyit vagy egy műveletet indít.
class BottomActionBar extends StatelessWidget {
  const BottomActionBar({super.key, required this.actions});

  final List<BottomAction> actions;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Material(
      color: theme.colorScheme.surfaceContainer,
      elevation: 3,
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            for (final a in actions)
              Expanded(
                child: Tooltip(
                  message: a.tooltip ?? a.label,
                  child: InkWell(
                  onTap: a.onTap,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(2, 8, 2, 6),
                    child: Builder(builder: (context) {
                      final c = a.onTap == null
                          ? theme.disabledColor
                          : a.color ?? theme.colorScheme.onSurfaceVariant;
                      return Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(a.icon, size: 22, color: c),
                          const SizedBox(height: 3),
                          Text(
                            a.label,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            textAlign: TextAlign.center,
                            style: theme.textTheme.labelSmall?.copyWith(color: c),
                          ),
                        ],
                      );
                    }),
                  ),
                ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
