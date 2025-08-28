import 'package:flame/components.dart';
import 'package:flame/game.dart';
import 'package:flame/input.dart';
import 'package:vector_math/vector_math.dart' as vm;
import 'package:flutter/material.dart';
import 'dart:math';
import 'dart:ui';

/// Base class for interactive 3D components
abstract class Interactive3D extends SpriteComponent {
  bool containsPoint(Vector2 point) {
    return position.x <= point.x &&
        point.x <= position.x + size.x &&
        position.y <= point.y &&
        point.y <= position.y + size.y;
  }

  void onTap();
}

/// Simplified 3D-like World for TruthForge - Basic Interactive World
class TruthForge3DWorld extends FlameGame {
  late Player3D player;
  late World3D worldContainer;

  // Simple game state
  vm.Vector3 cameraPosition = vm.Vector3(0, 5, 10);
  double cameraRotation = 0.0;

  @override
  Future<void> onLoad() async {
    await super.onLoad();

    print('🚀 TruthForge3DWorld starting...');

    // Initialize world container
    worldContainer = World3D();
    add(worldContainer);

    // Create simple environment
    await _createSimpleEnvironment();

    // Create player
    player = Player3D();
    worldContainer.add(player);

    // Add some basic interactive elements
    await _createBasicInteractions();

    print('✅ 3D World ready!');
  }

  // Create simple environment with basic buildings
  Future<void> _createSimpleEnvironment() async {
    print('🏗️ Creating simple environment...');

    // Add a few basic buildings
    final building1 = SimpleBuilding3D(
      name: 'Market Stall',
      position: Vector2(50, 100),
      size: Vector2(40, 30),
      color: const Color(0xFF8B4513),
    );
    worldContainer.add(building1);

    final building2 = SimpleBuilding3D(
      name: 'Community Center',
      position: Vector2(-50, 120),
      size: Vector2(60, 40),
      color: const Color(0xFF4169E1),
    );
    worldContainer.add(building2);

    final building3 = SimpleBuilding3D(
      name: 'School',
      position: Vector2(0, -80),
      size: Vector2(50, 35),
      color: const Color(0xFF228B22),
    );
    worldContainer.add(building3);
  }

  // Create basic interactive NPCs
  Future<void> _createBasicInteractions() async {
    print('🎮 Creating basic interactions...');

    // Add simple NPCs
    final npc1 = SimpleNPC3D(
      name: 'Market Vendor',
      position: Vector2(50, 100),
      dialogue: 'Welcome to our market! Always check your information sources.',
    );
    worldContainer.add(npc1);

    final npc2 = SimpleNPC3D(
      name: 'Community Leader',
      position: Vector2(-50, 120),
      dialogue: 'Our community values truth and verification above all.',
    );
    worldContainer.add(npc2);

    final npc3 = SimpleNPC3D(
      name: 'Teacher',
      position: Vector2(0, -80),
      dialogue: 'Education is the foundation of media literacy.',
    );
    worldContainer.add(npc3);
  }

  @override
  void update(double dt) {
    super.update(dt);
    // Simple camera follow
    cameraPosition = vm.Vector3(player.position.x, 5, player.position.y + 10);
  }

  // Simple touch handling
  void handleTapAtPoint(Vector2 point) {
    print('🎯 Tap at: (${point.x}, ${point.y})');

    for (final component in worldContainer.children) {
      if (component is Interactive3D && component.containsPoint(point)) {
        print('✅ Tapped ${component.runtimeType}');
        component.onTap();
        break;
      }
    }
  }
}

/// Simple 3D Building Component
class SimpleBuilding3D extends SpriteComponent {
  final String name;
  final Color color;

  SimpleBuilding3D({
    required this.name,
    required Vector2 position,
    required Vector2 size,
    required this.color,
  }) {
    this.position = position;
    this.size = size;
  }

  @override
  Future<void> onLoad() async {
    await super.onLoad();

    // Create simple building sprite
    final recorder = PictureRecorder();
    final canvas = Canvas(recorder);

    final paint = Paint()..color = color;
    canvas.drawRect(Rect.fromLTWH(0, 0, size.x, size.y), paint);

    // Add simple 3D effect
    final shadowPaint = Paint()..color = Color.lerp(color, Colors.black, 0.3)!;
    canvas.drawRect(
      Rect.fromLTWH(2, 2, size.x, size.y),
      shadowPaint,
    );

    // Add windows
    final windowPaint = Paint()..color = Colors.white.withOpacity(0.8);
    final windowSize = size.x / 6;
    for (int i = 0; i < 3; i++) {
      for (int j = 0; j < 2; j++) {
        canvas.drawRect(
          Rect.fromLTWH(
            i * (size.x / 3) + size.x / 6,
            j * (size.y / 3) + size.y / 4,
            windowSize,
            size.y / 6,
          ),
          windowPaint,
        );
      }
    }

    final picture = recorder.endRecording();
    sprite = Sprite(picture.toImageSync(size.x.toInt(), size.y.toInt()));
    anchor = Anchor.center;
  }
}

/// Simple Interactive NPC Component
class SimpleNPC3D extends Interactive3D {
  final String name;
  final String dialogue;

  SimpleNPC3D({
    required this.name,
    required Vector2 position,
    required this.dialogue,
  }) {
    this.position = position;
    size = Vector2(24, 32);
  }

  @override
  Future<void> onLoad() async {
    await super.onLoad();

    // Create simple NPC sprite
    final recorder = PictureRecorder();
    final canvas = Canvas(recorder);

    // Body (circle)
    final bodyPaint = Paint()..color = const Color(0xFF4A90E2);
    canvas.drawCircle(Offset(12, 20), 8, bodyPaint);

    // Head
    canvas.drawCircle(Offset(12, 10), 6, bodyPaint);

    // Simple face
    final eyePaint = Paint()..color = Colors.white;
    canvas.drawCircle(Offset(10, 8), 1, eyePaint);
    canvas.drawCircle(Offset(14, 8), 1, eyePaint);

    final picture = recorder.endRecording();
    sprite = Sprite(picture.toImageSync(24, 32));
    anchor = Anchor.center;
  }

  @override
  void onTap() {
    print('👤 $name: $dialogue');
  }
}

/// World Container Component
class World3D extends PositionComponent {
  @override
  Future<void> onLoad() async {
    await super.onLoad();
    // World container for all 3D-like elements
  }
}

/// Simple Player Character
class Player3D extends SpriteComponent {
  Player3D() {
    size = Vector2(20, 28);
    position = Vector2(0, 0);
  }

  @override
  Future<void> onLoad() async {
    await super.onLoad();

    // Create simple player sprite
    final recorder = PictureRecorder();
    final canvas = Canvas(recorder);

    // Body
    final bodyPaint = Paint()..color = const Color(0xFF00FF88);
    canvas.drawRect(Rect.fromLTWH(4, 8, 12, 16), bodyPaint);

    // Head
    canvas.drawCircle(Offset(10, 6), 5, bodyPaint);

    // Simple eyes
    final eyePaint = Paint()..color = Colors.white;
    canvas.drawCircle(Offset(8, 4), 1, eyePaint);
    canvas.drawCircle(Offset(12, 4), 1, eyePaint);

    final picture = recorder.endRecording();
    sprite = Sprite(picture.toImageSync(20, 28));
    anchor = Anchor.center;
  }

  void moveTo(Vector2 newPosition) {
    position = newPosition;
  }
}

/// Debug Indicator Component
class DebugIndicator3D extends SpriteComponent {
  @override
  Future<void> onLoad() async {
    await super.onLoad();

    // Create a small debug indicator
    final recorder = PictureRecorder();
    final canvas = Canvas(recorder);

    // Red debug square
    final debugPaint = Paint()..color = Colors.red;
    canvas.drawRect(Rect.fromLTWH(0, 0, 8, 8), debugPaint);

    // White border
    final borderPaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    canvas.drawRect(Rect.fromLTWH(0, 0, 8, 8), borderPaint);

    final picture = recorder.endRecording();
    sprite = Sprite(picture.toImageSync(8, 8));

    size = Vector2(8, 8);
    position = Vector2(10, 10); // Top-left corner
    anchor = Anchor.topLeft;
  }
}
