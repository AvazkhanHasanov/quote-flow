import 'dart:math';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class LiteRollingSwitch extends StatefulWidget {
  final bool value;
  final double width;
  final Function(bool) onChanged;
  final String textOff;
  final Color textOffColor;
  final String textOn;
  final Color textOnColor;
  final Color colorOn;
  final Color colorOff;
  final double textSize;
  final Duration animationDuration;
  final IconData iconOn;
  final IconData iconOff;
  final VoidCallback onTap;
  final VoidCallback onDoubleTap;
  final VoidCallback onSwipe;

  const LiteRollingSwitch({
    super.key,
    this.value = false,
    this.width = 130,
    this.textOff = "Off",
    this.textOn = "On",
    this.textSize = 14.0,
    this.colorOn = Colors.green,
    this.colorOff = Colors.red,
    this.iconOff = Icons.flag,
    this.iconOn = Icons.check,
    this.animationDuration = const Duration(milliseconds: 600),
    this.textOffColor = Colors.white,
    this.textOnColor = Colors.black,
    required this.onTap,
    required this.onDoubleTap,
    required this.onSwipe,
    required this.onChanged,
  });

  @override
  State<LiteRollingSwitch> createState() => _RollingSwitchState();
}

class _RollingSwitchState extends State<LiteRollingSwitch> with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late bool _turnState;
  bool _isDragging = false;

  @override
  void initState() {
    super.initState();
    _turnState = widget.value;
    _animationController = AnimationController(
      vsync: this,
      duration: widget.animationDuration,
      value: _turnState ? 1.0 : 0.0,
    );
  }

  @override
  void didUpdateWidget(LiteRollingSwitch oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.value != oldWidget.value && widget.value != _turnState) {
      _turnState = widget.value;
      _turnState ? _animationController.forward() : _animationController.reverse();
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _action() {
    _determine(changeState: true);
  }

  void _determine({bool changeState = false}) {
    if (mounted) {
      setState(() {
        if (changeState) _turnState = !_turnState;
        if (_turnState) {
          _animationController.forward();
        } else {
          _animationController.reverse();
        }
        widget.onChanged(_turnState);
      });
    }
  }

  void _handleDragStart(DragStartDetails details) {
    _animationController.stop();
    _isDragging = true;
  }

  void _handleDragUpdate(DragUpdateDetails details) {
    setState(() {
      _animationController.value += details.primaryDelta! / (widget.width - 44);
    });
  }

  void _handleDragEnd(DragEndDetails details) {
    _isDragging = false;
    // Snap to closest state based on current position and velocity
    if (details.primaryVelocity != null && details.primaryVelocity!.abs() > 300) {
      if (details.primaryVelocity! > 0) {
        _turnState = true;
        _animationController.forward();
      } else {
        _turnState = false;
        _animationController.reverse();
      }
    } else {
      if (_animationController.value > 0.5) {
        _turnState = true;
        _animationController.forward();
      } else {
        _turnState = false;
        _animationController.reverse();
      }
    }
    widget.onChanged(_turnState);
  }

  @override
  Widget build(BuildContext context) {
    final bool rtl = isRTL(context);

    return GestureDetector(
      onDoubleTap: () {
        _action();
        widget.onDoubleTap();
      },
      onTap: () {
        _action();
        widget.onTap();
      },
      onHorizontalDragStart: _handleDragStart,
      onHorizontalDragUpdate: _handleDragUpdate,
      onHorizontalDragEnd: _handleDragEnd,
      child: AnimatedBuilder(
        animation: _animationController,
        builder: (context, child) {
          // Use curve only when NOT dragging for smoother manual movement
          double value = _animationController.value;
          if (!_isDragging) {
            value = Curves.easeInOut.transform(value);
          }

          final Color? transitionColor = Color.lerp(widget.colorOff, widget.colorOn, value);

          return Container(
            padding: const EdgeInsets.all(4),
            width: widget.width,
            height: 44,
            decoration: BoxDecoration(
              color: transitionColor,
              borderRadius: BorderRadius.circular(50),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.1),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Stack(
              children: <Widget>[
                // Text Off
                Transform.translate(
                  offset: rtl ? Offset(-10 * value, 0) : Offset(10 * value, 0),
                  child: Opacity(
                    opacity: (1 - value).clamp(0.0, 1.0),
                    child: Container(
                      padding: rtl ? const EdgeInsets.only(left: 10) : const EdgeInsets.only(right: 10),
                      alignment: rtl ? Alignment.centerLeft : Alignment.centerRight,
                      height: 36,
                      child: Text(
                        widget.textOff,
                        style: TextStyle(
                          color: widget.textOffColor,
                          fontWeight: FontWeight.bold,
                          fontSize: widget.textSize,
                        ),
                      ),
                    ),
                  ),
                ),

                // Text On
                Transform.translate(
                  offset: rtl ? Offset(-10 * (1 - value), 0) : Offset(10 * (1 - value), 0),
                  child: Opacity(
                    opacity: value.clamp(0.0, 1.0),
                    child: Container(
                      padding: rtl ? const EdgeInsets.only(right: 5) : const EdgeInsets.only(left: 5),
                      alignment: rtl ? Alignment.centerRight : Alignment.centerLeft,
                      height: 36,
                      child: Text(
                        widget.textOn,
                        style: TextStyle(
                          color: widget.textOnColor,
                          fontWeight: FontWeight.bold,
                          fontSize: widget.textSize,
                        ),
                      ),
                    ),
                  ),
                ),

                // Rolling Thumb
                Transform.translate(
                  offset: rtl ? Offset((-widget.width + 44) * value, 0) : Offset((widget.width - 44) * value, 0),
                  child: Transform.rotate(
                    angle: value * 2 * pi,
                    child: Container(
                      height: 36,
                      width: 36,
                      alignment: Alignment.center,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black26,
                            blurRadius: 4,
                            offset: Offset(0, 1),
                          ),
                        ],
                      ),
                      child: Stack(
                        children: <Widget>[
                          Center(
                            child: Opacity(
                              opacity: (1 - value).clamp(0.0, 1.0),
                              child: Icon(
                                widget.iconOff,
                                size: 20,
                                color: transitionColor,
                              ),
                            ),
                          ),
                          Center(
                            child: Opacity(
                              opacity: value.clamp(0.0, 1.0),
                              child: Icon(
                                widget.iconOn,
                                size: 20,
                                color: transitionColor,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

bool isRTL(BuildContext context) {
  return Bidi.isRtlLanguage(Localizations.localeOf(context).languageCode);
}
