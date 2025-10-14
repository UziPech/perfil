import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;

class ProfileAvatar extends StatelessWidget {
  final double radius;
  final String? name;
  final String assetPath;

  const ProfileAvatar({
    super.key,
    this.radius = 72,
    this.name = 'Jane Doe',
    this.assetPath = 'assets/images/profile_pic.jpg',
  });

  Future<bool> _assetExists(String path) async {
    try {
      await rootBundle.load(path);
      return true;
    } catch (_) {
      return false;
    }
  }

  String _initials(String name) {
    final parts = name.trim().split(RegExp(r'\s+'));
    if (parts.isEmpty) return '';
    if (parts.length == 1) return parts[0][0].toUpperCase();
    return (parts[0][0] + parts[1][0]).toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    final badgeSize = (radius / 3).clamp(18.0, 26.0);

    return FutureBuilder<bool>(
      future: _assetExists(assetPath),
      builder: (context, snapshot) {
        final hasAsset = snapshot.data == true;

        Widget avatar = CircleAvatar(
          radius: radius,
          backgroundColor: hasAsset ? Colors.transparent : Colors.blue[100],
          backgroundImage: hasAsset
              ? const AssetImage('assets/images/profile_pic.jpg')
              : null,
          child: hasAsset
              ? null
              : Text(
                  _initials(name ?? ''),
                  style: TextStyle(
                    fontSize: radius / 2.8,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue[900],
                  ),
                ),
        );

        return SizedBox(
          width: radius * 2,
          height: radius * 2,
          child: Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.center,
            children: [
              avatar,
              // Badge centered at bottom, slightly overlapping
              Positioned(
                bottom: -(badgeSize / 3),
                child: Container(
                  width: badgeSize,
                  height: badgeSize,
                  padding: const EdgeInsets.all(2),
                  decoration: BoxDecoration(
                    color: Colors.blue,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 2),
                    boxShadow: [
                      const BoxShadow(
                        color: Color.fromRGBO(0, 0, 0, 0.12),
                        blurRadius: 6,
                        offset: Offset(0, 3),
                      ),
                    ],
                  ),
                  child: const Icon(Icons.check, size: 16, color: Colors.white),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
