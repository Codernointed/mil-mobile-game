import 'package:flutter/material.dart';
import 'package:truthforge/models/mission.dart';

/// Choice button widget for game choices
class ChoiceButtonWidget extends StatefulWidget {
  final Choice choice;
  final VoidCallback onPressed;
  final bool showStats;

  const ChoiceButtonWidget({
    super.key,
    required this.choice,
    required this.onPressed,
    this.showStats = true,
  });

  @override
  State<ChoiceButtonWidget> createState() => _ChoiceButtonWidgetState();
}

class _ChoiceButtonWidgetState extends State<ChoiceButtonWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  late Animation<double> _glowAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );

    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 0.95,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));

    _glowAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOut,
    ));
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _onTapDown(TapDownDetails details) {
    print('🎯 Choice tapped: ${widget.choice.id} - ${widget.choice.text}');
    _animationController.forward();
  }

  void _onTapUp(TapUpDetails details) {
    _animationController.reverse();
  }

  void _onTapCancel() {
    _animationController.reverse();
  }

  Color _getChoiceColor() {
    if (widget.choice.isCorrectChoice) {
      return const Color(0xFF00FF88); // Correct choice - green
    }

    // Different colors for different choice types
    final text = widget.choice.text.toLowerCase();
    if (text.contains('investigate') ||
        text.contains('verify') ||
        text.contains('check')) {
      return const Color(0xFF4A90E2); // Verification - blue
    }
    if (text.contains('share') ||
        text.contains('post') ||
        text.contains('spread')) {
      return const Color(0xFF9B59B6); // Sharing - purple
    }
    if (text.contains('report') || text.contains('flag')) {
      return const Color(0xFFF39C12); // Reporting - orange
    }
    if (text.contains('ignore') || text.contains('skip')) {
      return const Color(0xFF95A5A6); // Neutral - gray
    }

    return const Color(0xFF4A90E2); // Default blue
  }

  @override
  Widget build(BuildContext context) {
    final choiceColor = _getChoiceColor();

    return GestureDetector(
      onTapDown: _onTapDown,
      onTapUp: _onTapUp,
      onTapCancel: _onTapCancel,
      onTap: widget.onPressed,
      child: AnimatedBuilder(
        animation: _animationController,
        builder: (context, child) {
          return Transform.scale(
            scale: _scaleAnimation.value,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              decoration: BoxDecoration(
                color: choiceColor,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: choiceColor.withValues(
                        alpha: 0.3 + (_glowAnimation.value * 0.2)),
                    blurRadius: 8 + (_glowAnimation.value * 4),
                    spreadRadius: 1,
                  ),
                ],
                border: widget.choice.isCorrectChoice
                    ? Border.all(
                        color: Colors.white,
                        width: 2,
                      )
                    : null,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        widget.choice.displayText,
                        style:
                            Theme.of(context).textTheme.titleMedium?.copyWith(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                ),
                      ),
                      if (widget.choice.isCorrectChoice) ...[
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.all(4),
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.check,
                            color: Color(0xFF00FF88),
                            size: 16,
                          ),
                        ),
                      ],
                    ],
                  ),
                  if (widget.showStats &&
                      widget.choice.statChanges.hasChanges) ...[
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        if (widget.choice.statChanges.communityTrust != 0)
                          _buildStatIndicator(
                            'Trust',
                            widget.choice.statChanges.communityTrust,
                            Icons.people,
                          ),
                        if (widget.choice.statChanges.milScore != 0) ...[
                          const SizedBox(width: 16),
                          _buildStatIndicator(
                            'MIL',
                            widget.choice.statChanges.milScore,
                            Icons.school,
                          ),
                        ],
                        if (widget.choice.statChanges.personalIntegrity !=
                            0) ...[
                          const SizedBox(width: 16),
                          _buildStatIndicator(
                            'Integrity',
                            widget.choice.statChanges.personalIntegrity,
                            Icons.shield,
                          ),
                        ],
                      ],
                    ),
                  ],
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildStatIndicator(String label, int value, IconData icon) {
    final isPositive = value > 0;
    final color = isPositive ? Colors.white : const Color(0xFFFFD700);

    return Row(
      children: [
        Icon(
          icon,
          size: 16,
          color: color,
        ),
        const SizedBox(width: 4),
        Text(
          '${isPositive ? '+' : ''}$value',
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: color,
                fontWeight: FontWeight.w600,
              ),
        ),
      ],
    );
  }
}

/// Choice grid for multiple choices
class ChoiceGridWidget extends StatelessWidget {
  final List<Choice> choices;
  final Function(Choice) onChoiceSelected;
  final int crossAxisCount;

  const ChoiceGridWidget({
    super.key,
    required this.choices,
    required this.onChoiceSelected,
    this.crossAxisCount = 1,
  });

  @override
  Widget build(BuildContext context) {
    if (crossAxisCount == 1) {
      return Column(
        children: choices.map((choice) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: ChoiceButtonWidget(
              choice: choice,
              onPressed: () => onChoiceSelected(choice),
            ),
          );
        }).toList(),
      );
    }

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 2.5,
      ),
      itemCount: choices.length,
      itemBuilder: (context, index) {
        final choice = choices[index];
        return ChoiceButtonWidget(
          choice: choice,
          onPressed: () => onChoiceSelected(choice),
          showStats: false,
        );
      },
    );
  }
}

/// Animated choice reveal widget
class AnimatedChoiceRevealWidget extends StatefulWidget {
  final List<Choice> choices;
  final Function(Choice) onChoiceSelected;
  final Duration staggerDelay;

  const AnimatedChoiceRevealWidget({
    super.key,
    required this.choices,
    required this.onChoiceSelected,
    this.staggerDelay = const Duration(milliseconds: 200),
  });

  @override
  State<AnimatedChoiceRevealWidget> createState() =>
      _AnimatedChoiceRevealWidgetState();
}

class _AnimatedChoiceRevealWidgetState extends State<AnimatedChoiceRevealWidget>
    with TickerProviderStateMixin {
  late List<AnimationController> _controllers;
  late List<Animation<double>> _animations;

  @override
  void initState() {
    super.initState();
    _controllers = List.generate(
      widget.choices.length,
      (index) => AnimationController(
        duration: const Duration(milliseconds: 600),
        vsync: this,
      ),
    );

    _animations = _controllers.map((controller) {
      return Tween<double>(
        begin: 0.0,
        end: 1.0,
      ).animate(CurvedAnimation(
        parent: controller,
        curve: Curves.elasticOut,
      ));
    }).toList();

    _startAnimations();
  }

  void _startAnimations() async {
    for (int i = 0; i < _controllers.length; i++) {
      await Future.delayed(widget.staggerDelay);
      _controllers[i].forward();
    }
  }

  @override
  void dispose() {
    for (final controller in _controllers) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: List.generate(widget.choices.length, (index) {
        return AnimatedBuilder(
          animation: _animations[index],
          builder: (context, child) {
            return Transform.translate(
              offset: Offset(0, 50 * (1 - _animations[index].value)),
              child: Opacity(
                opacity: _animations[index].value,
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: ChoiceButtonWidget(
                    choice: widget.choices[index],
                    onPressed: () =>
                        widget.onChoiceSelected(widget.choices[index]),
                  ),
                ),
              ),
            );
          },
        );
      }),
    );
  }
}
