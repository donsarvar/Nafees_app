import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../app/theme/nafees_theme.dart';
import '../../app/theme/nafees_tokens.dart';
import '../../l10n/app_localizations.dart';
import 'nafees_buttons.dart';
import 'nafees_glass.dart';

/// Opens a NAFEES floating glass bottom sheet matching `Sheet` in `primitives.tsx`.
Future<T?> showNafeesSheet<T>({
  required BuildContext context,
  required String title,
  required WidgetBuilder builder,
}) {
  final colors = context.nafeesColors;
  final disableAnimations = MediaQuery.disableAnimationsOf(context);

  return showGeneralDialog<T>(
    context: context,
    barrierDismissible: true,
    barrierLabel: MaterialLocalizations.of(context).modalBarrierDismissLabel,
    barrierColor: Colors.transparent,
    transitionDuration: disableAnimations
        ? Duration.zero
        : NafeesMotion.sheetPanelDuration,
    pageBuilder: (dialogContext, animation, secondaryAnimation) {
      return _NafeesSheetDialog(
        title: title,
        colors: colors,
        animation: animation,
        child: builder(dialogContext),
      );
    },
  );
}

class _NafeesSheetDialog extends StatelessWidget {
  const _NafeesSheetDialog({
    required this.title,
    required this.colors,
    required this.animation,
    required this.child,
  });

  final String title;
  final NafeesColors colors;
  final Animation<double> animation;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final bottomInset = MediaQuery.viewPaddingOf(context).bottom;
    final maxHeight = MediaQuery.sizeOf(context).height * 0.82;

    final fadeAnim = CurvedAnimation(parent: animation, curve: Curves.easeOut);
    final slideAnim =
        Tween<Offset>(begin: const Offset(0, 1.08), end: Offset.zero).animate(
          CurvedAnimation(
            parent: animation,
            curve: NafeesMotion.sheetPanelCurve,
          ),
        );

    return Material(
      type: MaterialType.transparency,
      child: Stack(
        children: [
          // Blurred plum/30 backdrop
          FadeTransition(
            opacity: fadeAnim,
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => Navigator.of(context).pop(),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 2.5, sigmaY: 2.5),
                child: Container(color: colors.plum.withValues(alpha: 0.30)),
              ),
            ),
          ),
          // Floating glass-strong + glass-sheen panel
          Align(
            alignment: Alignment.bottomCenter,
            child: SlideTransition(
              position: slideAnim,
              child: Padding(
                padding: EdgeInsets.fromLTRB(
                  NafeesSpacing.sheetInset,
                  NafeesSpacing.sheetInset,
                  NafeesSpacing.sheetInset,
                  NafeesSpacing.sheetInset + bottomInset,
                ),
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    maxWidth: 430,
                    maxHeight: maxHeight,
                  ),
                  child: NafeesGlassContainer(
                    strong: true,
                    sheen: true,
                    borderRadius: NafeesRadii.sheet,
                    padding: const EdgeInsets.fromLTRB(
                      NafeesSpacing.sheetPadding,
                      16,
                      NafeesSpacing.sheetPadding,
                      NafeesSpacing.sheetPaddingBottom,
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Center(
                          child: Container(
                            width: 40,
                            height: 4,
                            decoration: BoxDecoration(
                              color: colors.border,
                              borderRadius: BorderRadius.circular(999),
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                title,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: NafeesTypography.display(
                                  fontSize: 24,
                                  fontWeight: FontWeight.w600,
                                  color: colors.primary,
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            NafeesGlassIconButton(
                              semanticLabel: l10n.closeLabel,
                              onPressed: () => Navigator.of(context).pop(),
                              icon: const Icon(LucideIcons.x, size: 16),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        Flexible(
                          child: SingleChildScrollView(
                            physics: const BouncingScrollPhysics(),
                            child: child,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
