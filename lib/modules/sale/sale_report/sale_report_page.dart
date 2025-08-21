import 'package:flutter/material.dart';
import 'package:get/get.dart';

import './sale_report_controller.dart';

class SaleReportPage extends GetView<SaleReportController> {
  const SaleReportPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(title: const Text('SaleReportPage')),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Row(
                children: [
                  Expanded(child: Header()),
                  Expanded(child: Header()),
                ],
              ),
            ),
            Stack(
              children: [
                TelaInterna(),
                Triagulo(),
              ],
            ),
          ],
        )
        // Stack(
        //   fit: StackFit.expand,
        //   children: [
        //     Align(
        //       alignment: Alignment.bottomCenter,
        //       child: SizedBox(
        //         height: MediaQuery.of(context).size.height - 200 - 40,
        //         child: TelaInterna(),
        //       ),
        //     ),
        //     Align(
        //       alignment: Alignment.topCenter,
        //       child: SizedBox(
        //         height: 200 + 40,
        //         child: Stack(
        //           children: [
        //             Header(),
        //             Positioned(
        //               left: 0,
        //               bottom: 0,
        //               right: 0,
        //               child: Triagulo(),
        //             ),
        //           ],
        //         ),
        //       ),
        //     ),
        //   ],
        // ),
        );
  }
}

class _DownTrianglePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.blue
      ..style = PaintingStyle.fill;

    final path = Path()
      ..moveTo(0, 0)
      ..lineTo(size.width, 0)
      ..lineTo(size.width / 2, size.height)
      ..close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class TelaInterna extends StatelessWidget {
  const TelaInterna({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.yellow,
      child: Column(
        children: [
          Container(
            height: 200,
            color: Colors.red,
            child: Center(
              child: Text(
                'Sale Report',
                style: TextStyle(fontSize: 24, color: Colors.black54),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class Triagulo extends StatelessWidget {
  const Triagulo({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      // left: (MediaQuery.of(context).size.width / 4) - 40,
      right: (MediaQuery.of(context).size.width / 4) - 40,
      child: CustomPaint(
        size: const Size(60, 40),
        painter: _DownTrianglePainter(),
      ),
    );
  }
}

class Header extends StatelessWidget {
  const Header({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 200,
      color: Colors.green,
      child: Center(
        child: Text(
          'Sale Report',
          style: TextStyle(fontSize: 24, color: Colors.black54),
        ),
      ),
    );
  }
}
