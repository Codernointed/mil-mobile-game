import 'package:flutter/material.dart';

/// Trust bar widget showing community trust level
class TrustBarWidget extends StatelessWidget {
  final int trust;
  final bool showDetails;
  final double height;
  final Duration animationDuration;

  const TrustBarWidget({
    super.key,
    required this.trust,
    this.showDetails = false,
    this.height = 8,
    this.animationDuration = const Duration(milliseconds: 800),
  });

  Color get _trustColor {
    if (trust >= 80) return const Color(0xFF00FF88); // Green
    if (trust >= 60) return const Color(0xFFF39C12); // Orange
    if (trust >= 40) return const Color(0xFFFFA726); // Dark Orange
    if (trust >= 20) return const Color(0xFFFF7043); // Red Orange
    return const Color(0xFFFF4444); // Red
  }

  String get _trustLevel {
    if (trust >= 80) return 'Excellent';
    if (trust >= 60) return 'Good';
    if (trust >= 40) return 'Fair';
    if (trust >= 20) return 'Poor';
    return 'Critical';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 8,
            spreadRadius: 1,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (showDetails) ...[
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Community Trust',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: _trustColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    _trustLevel,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: _trustColor,
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
          ],
          Container(
            height: height,
            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.circular(height / 2),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(height / 2),
              child: LinearProgressIndicator(
                value: trust / 100,
                backgroundColor: Colors.transparent,
                valueColor: AlwaysStoppedAnimation<Color>(_trustColor),
              ),
            ),
          ),
          if (showDetails) ...[
            const SizedBox(height: 4),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '0',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Colors.grey[600],
                      ),
                ),
                Text(
                  '$trust/100',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: _trustColor,
                        fontWeight: FontWeight.w600,
                      ),
                ),
                Text(
                  '100',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Colors.grey[600],
                      ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

/// Animated trust bar with particles and glow effects
class AnimatedTrustBarWidget extends StatefulWidget {
  final int oldTrust;
  final int newTrust;
  final bool showParticles;

  const AnimatedTrustBarWidget({
    super.key,
    required this.oldTrust,
    required this.newTrust,
    this.showParticles = true,
  });

  @override
  State<AnimatedTrustBarWidget> createState() => _AnimatedTrustBarWidgetState();
}

class _AnimatedTrustBarWidgetState extends State<AnimatedTrustBarWidget>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _progressAnimation;
  late Animation<double> _glowAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );

    _progressAnimation = Tween<double>(
      begin: widget.oldTrust / 100,
      end: widget.newTrust / 100,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOutCubic,
    ));

    _glowAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: const Interval(0.0, 0.6, curve: Curves.easeOut),
    ));

    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isPositive = widget.newTrust > widget.oldTrust;
    final trustColor = _getTrustColor(widget.newTrust);

    return AnimatedBuilder(
      animation: _animationController,
      builder: (context, child) {
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: trustColor.withValues(alpha: _glowAnimation.value * 0.3),
                blurRadius: 12 + (_glowAnimation.value * 8),
                spreadRadius: 2,
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Community Trust',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(
                      color: trustColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      _getTrustLevel(widget.newTrust),
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: trustColor,
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Stack(
                children: [
                  Container(
                    height: 12,
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),
                  Container(
                    height: 12,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(6),
                      child: LinearProgressIndicator(
                        value: _progressAnimation.value,
                        backgroundColor: Colors.transparent,
                        valueColor: AlwaysStoppedAnimation<Color>(trustColor),
                      ),
                    ),
                  ),
                  // Particles effect
                  if (widget.showParticles && isPositive)
                    Positioned.fill(
                      child: IgnorePointer(
                        child: _buildParticles(trustColor),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 4),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '0',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Colors.grey[600],
                        ),
                  ),
                  Text(
                    '${(_progressAnimation.value * 100).round()}/100',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: trustColor,
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                  Text(
                    '100',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Colors.grey[600],
                        ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildParticles(Color color) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(6),
      ),
      child: Stack(
        children: List.generate(
          8,
          (index) => Positioned(
            left: (index * 20.0) + (_animationController.value * 100),
            top: 2,
            child: Opacity(
              opacity: (1 - _animationController.value) * 0.8,
              child: Container(
                width: 4,
                height: 4,
                decoration: BoxDecoration(
                  color: color,
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Color _getTrustColor(int trust) {
    if (trust >= 80) return const Color(0xFF00FF88); // Green
    if (trust >= 60) return const Color(0xFFF39C12); // Orange
    if (trust >= 40) return const Color(0xFFFFA726); // Dark Orange
    if (trust >= 20) return const Color(0xFFFF7043); // Red Orange
    return const Color(0xFFFF4444); // Red
  }

  String _getTrustLevel(int trust) {
    if (trust >= 80) return 'Excellent';
    if (trust >= 60) return 'Good';
    if (trust >= 40) return 'Fair';
    if (trust >= 20) return 'Poor';
    return 'Critical';
  }
}
