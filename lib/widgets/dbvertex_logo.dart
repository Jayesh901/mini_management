import 'package:flutter/material.dart';

class DbVertexLogo extends StatelessWidget {
  final double scale;
  const DbVertexLogo({super.key, this.scale = 1.0});

  @override
  Widget build(BuildContext context) {
    return Transform.scale(
      scale: scale,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  SizedBox(width: 36),
                  Row(
                    children: [
                      _PixelDot(color: Color(0xFFFF6600)),
                      SizedBox(width: 2),
                      _PixelDot(color: Color(0xFFFF6600)),
                      SizedBox(width: 2),
                      _PixelDot(color: Colors.black),
                      SizedBox(width: 2),
                      _PixelDot(color: Colors.black),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 2),
              Text(
                'DVB',
                style: TextStyle(
                  fontFamily: 'sans-serif',
                  fontWeight: FontWeight.w900,
                  fontSize: 32,
                  letterSpacing: -1,
                  color: Colors.black,
                ),
              ),
            ],
          ),
          const SizedBox(width: 12),
          Container(
            height: 38,
            width: 1.5,
            color: Colors.grey.shade400,
            margin: const EdgeInsets.symmetric(horizontal: 8),
          ),
          const SizedBox(width: 4),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              RichText(
                text: const TextSpan(
                  children: [
                    TextSpan(
                      text: 'DB',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 24,
                        color: Colors.black,
                        letterSpacing: -0.5,
                      ),
                    ),
                    TextSpan(
                      text: 'Vertex',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 24,
                        color: Color(0xFFFF6600),
                        letterSpacing: -0.5,
                      ),
                    ),
                  ],
                ),
              ),
              const Text(
                'TECHNOLOGY',
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 4.5,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 4),
              Row(
                children: [
                  Container(height: 1, width: 20, color: Colors.grey),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 4),
                    child: Text(
                      'INNOVATE · BUILD · GROW',
                      style: TextStyle(
                        fontSize: 7,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 1.2,
                        color: Colors.grey,
                      ),
                    ),
                  ),
                  Container(height: 1, width: 20, color: Colors.grey),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _PixelDot extends StatelessWidget {
  final Color color;
  const _PixelDot({required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 4,
      height: 4,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(0.5),
      ),
    );
  }
}
