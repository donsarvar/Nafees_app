import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../app/theme/nafees_theme.dart';
import '../../../../app/theme/nafees_tokens.dart';
import '../../../../core/storage/preferences_provider.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../shared/components/nafees_glass.dart';

/// Persisted 3-way ThemeMode selector (`Light`, `Dark`, `System`).
class ThemeSelector extends ConsumerWidget {
  const ThemeSelector({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final current = ref.watch(themeModeProvider);
    final colors = context.nafeesColors;
    final l10n = AppLocalizations.of(context);

    final options = [
      (mode: ThemeMode.light, label: l10n.themeLight, icon: LucideIcons.sun),
      (mode: ThemeMode.dark, label: l10n.themeDark, icon: LucideIcons.moon),
      (
        mode: ThemeMode.system,
        label: l10n.themeSystem,
        icon: LucideIcons.monitor,
      ),
    ];

    return Semantics(
      label: l10n.appearanceTitle,
      child: NafeesGlassContainer(
        borderRadius: 999,
        padding: const EdgeInsets.all(4),
        child: Row(
          children: options.map((opt) {
            final selected = current == opt.mode;
            return Expanded(
              child: Semantics(
                button: true,
                selected: selected,
                label: opt.label,
                child: InkWell(
                  borderRadius: BorderRadius.circular(999),
                  onTap: () => ref
                      .read(themeModeProvider.notifier)
                      .setThemeMode(opt.mode),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    constraints: const BoxConstraints(
                      minHeight: NafeesSpacing.buttonMinHeight,
                    ),
                    decoration: BoxDecoration(
                      gradient: selected ? colors.rubyGradient : null,
                      borderRadius: BorderRadius.circular(999),
                      boxShadow: selected ? colors.ctaShadows : null,
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          opt.icon,
                          size: 16,
                          color: selected
                              ? colors.primaryButtonText
                              : colors.mutedForeground,
                        ),
                        const SizedBox(width: 6),
                        Flexible(
                          child: Text(
                            opt.label,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: NafeesTypography.sans(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: selected
                                  ? colors.primaryButtonText
                                  : colors.mutedForeground,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}
