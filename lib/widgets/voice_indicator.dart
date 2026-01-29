import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class VoiceIndicator extends StatefulWidget {
  final bool isListening;
  final bool isProcessing;
  final bool isSpeaking;
  final VoidCallback? onTap;

  const VoiceIndicator({
    Key? key,
    this.isListening = false,
    this.isProcessing = false,
    this.isSpeaking = false,
    this.onTap,
  }) : super(key: key);

  @override
  State<VoiceIndicator> createState() => _VoiceIndicatorState();
}

class _VoiceIndicatorState extends State<VoiceIndicator> with TickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: Duration(milliseconds: 1500))..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return Container(
            width: 200 + (_controller.value * 40),
            height: 200 + (_controller.value * 40),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  AppTheme.rose.withOpacity(0.3),
                  AppTheme.lavender.withOpacity(0.1),
                  Colors.transparent,
                ],
              ),
            ),
            child: Center(
              child: Container(
                width: 140,
                height: 140,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white,
                  boxShadow: [BoxShadow(color: AppTheme.rose.withOpacity(0.3), blurRadius: 20)],
                ),
                child: Icon(
                  widget.isListening ? Icons.mic : Icons.mic_none,
                  size: 70,
                  color: AppTheme.sage,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}