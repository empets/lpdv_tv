import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

class RefreshTriggerListener extends StatefulWidget {
  const RefreshTriggerListener({
    super.key,
    required this.trigger,
    required this.onRefresh,
    required this.child,
  });

  final ValueListenable<int>? trigger;
  final void Function(BuildContext context) onRefresh;
  final Widget child;

  @override
  State<RefreshTriggerListener> createState() => _RefreshTriggerListenerState();
}

class _RefreshTriggerListenerState extends State<RefreshTriggerListener> {
  @override
  void initState() {
    super.initState();
    widget.trigger?.addListener(_handleTrigger);
  }

  @override
  void didUpdateWidget(covariant RefreshTriggerListener oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.trigger != widget.trigger) {
      oldWidget.trigger?.removeListener(_handleTrigger);
      widget.trigger?.addListener(_handleTrigger);
    }
  }

  @override
  void dispose() {
    widget.trigger?.removeListener(_handleTrigger);
    super.dispose();
  }

  void _handleTrigger() {
    if (!mounted) return;
    widget.onRefresh(context);
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
