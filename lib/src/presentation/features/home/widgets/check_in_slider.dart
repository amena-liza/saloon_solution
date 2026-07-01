import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../core/theme/theme.dart';

class CheckInSlider extends StatefulWidget {
  const CheckInSlider({
    super.key,
    required this.isCheckedIn,
    required this.label,
    required this.onCheckInComplete,
    required this.onLogoutTap,
    this.isLoading = false,
  });

  final bool isCheckedIn;
  final String label;
  final VoidCallback onCheckInComplete;
  final VoidCallback onLogoutTap;
  final bool isLoading;

  static const _thumbSize = 48.0;
  static const _trackHeight = 56.0;
  static const _completionThreshold = 0.85;

  @override
  State<CheckInSlider> createState() => _CheckInSliderState();
}

class _CheckInSliderState extends State<CheckInSlider>
    with SingleTickerProviderStateMixin {
  double _dragOffset = 0;
  late AnimationController _snapController;
  Animation<double>? _snapAnimation;

  @override
  void initState() {
    super.initState();
    _snapController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 250),
    );
  }

  @override
  void didUpdateWidget(CheckInSlider oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isCheckedIn && !oldWidget.isCheckedIn) {
      _dragOffset = 0;
    }
  }

  @override
  void dispose() {
    _snapController.dispose();
    super.dispose();
  }

  void _animateTo(double target, {VoidCallback? onComplete}) {
    final start = _dragOffset;
    _snapAnimation = Tween<double>(begin: start, end: target).animate(
      CurvedAnimation(parent: _snapController, curve: Curves.easeOut),
    )..addListener(() {
        setState(() => _dragOffset = _snapAnimation!.value);
      });
    _snapController
      ..reset()
      ..forward().whenComplete(() {
        onComplete?.call();
      });
  }

  void _onDragEnd(double maxDrag) {
    if (_dragOffset >= maxDrag * CheckInSlider._completionThreshold) {
      _animateTo(maxDrag, onComplete: () {
        HapticFeedback.lightImpact();
        widget.onCheckInComplete();
      });
    } else {
      _animateTo(0);
    }
  }

  @override
  Widget build(BuildContext context) {
    final homeColors = context.color.home;

    if (widget.isCheckedIn) {
      return Align(
        alignment: Alignment.centerRight,
        child: _ThumbButton(
          icon: Icons.logout,
          onTap: widget.onLogoutTap,
          isLoading: widget.isLoading,
        ),
      );
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final maxDrag = constraints.maxWidth - CheckInSlider._thumbSize;
        final fillWidth = _dragOffset + CheckInSlider._thumbSize;

        return GestureDetector(
          onHorizontalDragStart: (_) {
            _snapController.stop();
          },
          onHorizontalDragUpdate: (details) {
            setState(() {
              _dragOffset = (_dragOffset + details.delta.dx).clamp(0, maxDrag);
            });
          },
          onHorizontalDragEnd: (_) => _onDragEnd(maxDrag),
          child: Container(
            height: CheckInSlider._trackHeight,
            decoration: BoxDecoration(
              color: homeColors.checkInTrack,
              borderRadius: BorderRadius.circular(CheckInSlider._trackHeight / 2),
              boxShadow: [
                BoxShadow(
                  color: homeColors.cardShadow,
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Stack(
              alignment: Alignment.centerLeft,
              children: [
                if (_dragOffset > 0)
                  Positioned(
                    left: 0,
                    top: 0,
                    bottom: 0,
                    width: fillWidth,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color: homeColors.checkInTrackFill,
                        borderRadius: BorderRadius.circular(
                          CheckInSlider._trackHeight / 2,
                        ),
                      ),
                    ),
                  ),
                Center(
                  child: Text(
                    widget.label,
                    style: context.textStyle.bodyMedium.copyWith(
                      fontWeight: FontWeight.w700,
                      fontSize: 16,
                    ),
                  ),
                ),
                Positioned(
                  left: _dragOffset,
                  child: _ThumbButton(
                    icon: Icons.arrow_forward,
                    onTap: null,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _ThumbButton extends StatelessWidget {
  const _ThumbButton({
    required this.icon,
    required this.onTap,
    this.isLoading = false,
  });

  final IconData icon;
  final VoidCallback? onTap;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: context.color.primary,
      shape: const CircleBorder(),
      child: InkWell(
        onTap: isLoading ? null : onTap,
        customBorder: const CircleBorder(),
        child: SizedBox(
          width: CheckInSlider._thumbSize,
          height: CheckInSlider._thumbSize,
          child: isLoading
              ? Padding(
                  padding: EdgeInsets.all(context.spacing.s12),
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: context.color.onPrimary,
                  ),
                )
              : Icon(icon, color: context.color.onPrimary, size: 22),
        ),
      ),
    );
  }
}
