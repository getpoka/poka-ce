import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:material_ui/material_ui.dart';
import 'package:poka_ce/shared/widgets/poka_icon.dart';

class PokaSlidableAction extends StatelessWidget {
  const new({
    required this.icon,
    required this.color,
    required this.onPressed,
    this.isDestructive = false,
    this.semanticLabel,
    super.key,
  });

  final IconData icon;
  final Color color;
  final VoidCallback onPressed;
  final bool isDestructive;

  /// What the icon does, for screen readers.
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    return CustomSlidableAction(
      onPressed: (ctx) {
        unawaited(isDestructive ? HapticFeedback.mediumImpact() : HapticFeedback.lightImpact());
        onPressed();
      },
      backgroundColor: Colors.transparent,
      foregroundColor: color,
      child: Semantics(
        label: semanticLabel,
        child: PokaIcon(icon: icon, color: color, size: PokaIconSize.small),
      ),
    );
  }
}
