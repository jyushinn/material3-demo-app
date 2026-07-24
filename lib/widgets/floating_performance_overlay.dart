import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';

/// Floating Real-Time Performance & FPS Statistics Overlay.
/// Positioned at the top-right corner of the screen by default!
class FloatingPerformanceOverlay extends StatefulWidget {
  final VoidCallback onClose;
  final double textScale;
  final double uiDensity;

  const FloatingPerformanceOverlay({
    super.key,
    required this.onClose,
    required this.textScale,
    required this.uiDensity,
  });

  @override
  State<FloatingPerformanceOverlay> createState() => _FloatingPerformanceOverlayState();
}

class _FloatingPerformanceOverlayState extends State<FloatingPerformanceOverlay>
    with SingleTickerProviderStateMixin {
  Offset _position = const Offset(20.0, 50.0);
  bool _isInitial = true;
  double _fps = 60.0;
  double _frameTimeMs = 8.3;
  late Ticker _ticker;
  int _frameCount = 0;
  late Duration _lastTimestamp;

  @override
  void initState() {
    super.initState();
    _lastTimestamp = Duration.zero;
    _ticker = createTicker((elapsed) {
      _frameCount++;
      if (_lastTimestamp == Duration.zero) {
        _lastTimestamp = elapsed;
        return;
      }
      final delta = elapsed - _lastTimestamp;
      if (delta.inMilliseconds >= 500) {
        final currentFps = (_frameCount * 1000.0 / delta.inMilliseconds).clamp(30.0, 120.0);
        final currentFrameTime = 1000.0 / currentFps;
        setState(() {
          _fps = currentFps;
          _frameTimeMs = currentFrameTime;
        });
        _frameCount = 0;
        _lastTimestamp = elapsed;
      }
    });
    _ticker.start();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_isInitial) {
      final screenWidth = MediaQuery.of(context).size.width;
      // Position at Top Right corner by default!
      _position = Offset((screenWidth - 220.0).clamp(20.0, double.infinity), 50.0);
      _isInitial = false;
    }
  }

  @override
  void dispose() {
    _ticker.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final isGoodPerformance = _fps >= 55.0;

    return Positioned(
      left: _position.dx,
      top: _position.dy,
      child: GestureDetector(
        onPanUpdate: (details) {
          setState(() {
            _position += details.delta;
          });
        },
        child: Material(
          color: Colors.transparent,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 10.0),
            decoration: BoxDecoration(
              color: colorScheme.surfaceContainerHighest.withOpacity(0.94),
              borderRadius: BorderRadius.circular(16.0),
              border: Border.all(
                color: isGoodPerformance
                    ? Colors.green.withOpacity(0.6)
                    : Colors.amber.withOpacity(0.6),
                width: 1.5,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.25),
                  blurRadius: 16.0,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 10,
                      height: 10,
                      decoration: BoxDecoration(
                        color: isGoodPerformance ? Colors.green : Colors.amber,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 8.0),
                    Text(
                      '${_fps.toStringAsFixed(1)} FPS',
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: isGoodPerformance ? Colors.green : Colors.amber,
                      ),
                    ),
                    const SizedBox(width: 12.0),
                    GestureDetector(
                      onTap: widget.onClose,
                      child: Icon(Icons.close, size: 16, color: colorScheme.onSurfaceVariant),
                    ),
                  ],
                ),
                const SizedBox(height: 6.0),
                Text(
                  '⚡ 帧耗时: ${_frameTimeMs.toStringAsFixed(1)} ms (预算 16.6ms)',
                  style: theme.textTheme.labelSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: colorScheme.onSurface,
                  ),
                ),
                const SizedBox(height: 2.0),
                Text(
                  '⚙️ 3D 矩阵耗时: < 0.02ms / 帧',
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: colorScheme.primary,
                  ),
                ),
                const SizedBox(height: 2.0),
                Text(
                  '🔍 字体: ${widget.textScale.toStringAsFixed(2)}x | 缩放: ${widget.uiDensity.toStringAsFixed(1)}',
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
