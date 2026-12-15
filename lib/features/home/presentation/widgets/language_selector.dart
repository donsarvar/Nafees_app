import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/theme/nafees_theme.dart';
import '../../../../app/theme/nafees_tokens.dart';
import '../../../../core/storage/preferences_provider.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../shared/components/nafees_glass.dart';

/// Persisted 3-way Language selector (`O‘zbek`, `Русский`, `English`).
class LanguageSelector extends ConsumerWidget {
  const LanguageSelector({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final current = ref.watch(localeProvider);
    final colors = context.nafeesColors;
    final l10n = AppLocalizations.of(context);

    final options = [
      (locale: const Locale('uz'), label: l10n.langUzbek),
      (locale: const Locale('ru'), label: l10n.langRussian),
      (locale: const Locale('en'), label: l10n.langEnglish),
    ];

    return Semantics(
      label: l10n.languageTitle,
      child: NafeesGlassContainer(
        borderRadius: 999,
        padding: const EdgeInsets.all(4),
        child: Row(
          children: options.map((opt) {
            final selected = current.languageCode == opt.locale.languageCode;
            return Expanded(
              child: Semantics(
                button: true,
                selected: selected,
                label: opt.label,
                child: InkWell(
                  borderRadius: BorderRadius.circular(999),
                  onTap: () =>
                      ref.read(localeProvider.notifier).setLocale(opt.locale),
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
                    padding: const EdgeInsets.symmetric(horizontal: 6),
                    child: Center(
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
