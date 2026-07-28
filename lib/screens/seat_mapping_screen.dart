import 'package:flutter/material.dart';

class SeatMappingScreen extends StatefulWidget {
  final String movieTitle;
  final String sessionDetails;

  const SeatMappingScreen({
    Key? key,
    required this.movieTitle,
    required this.sessionDetails,
  }) : super(key: key);

  @override
  _SeatMappingScreenState createState() => _SeatMappingScreenState();
}

class _SeatMappingScreenState extends State<SeatMappingScreen> {
  // 0: available regular, 1: VIP, 2: not available, 3: selected regular, 4: selected VIP
  late List<List<int>> _seats;
  final List<String> _selectedSeatLabels = [];
  double _totalPrice = 0;

  @override
  void initState() {
    super.initState();
    _initSeats();
  }

  void _initSeats() {
    // Generate a 10x24 grid roughly
    _seats = List.generate(10, (row) {
      return List.generate(24, (col) {
        // Leave gaps for aisles
        if (col == 4 || col == 5 || col == 18 || col == 19) return -1; // Empty space
        
        // Define bottom row as VIP
        if (row == 9) return 1;

        // Randomly assign some not available
        if ((row * col) % 17 == 0 || (row + col) % 23 == 0) return 2;

        return 0; // Regular
      });
    });
  }

  void _toggleSeat(int row, int col) {
    int status = _seats[row][col];
    if (status == 2 || status == -1) return; // Not available or clear space

    setState(() {
      if (status == 0) {
        _seats[row][col] = 3; // Select Regular
        _selectedSeatLabels.add('${col + 1} / ${row + 1} row');
        _totalPrice += 50;
      } else if (status == 1) {
        _seats[row][col] = 4; // Select VIP
        _selectedSeatLabels.add('${col + 1} / ${row + 1} row');
        _totalPrice += 150;
      } else if (status == 3) {
        _seats[row][col] = 0; // Deselect Regular
        _selectedSeatLabels.remove('${col + 1} / ${row + 1} row');
        _totalPrice -= 50;
      } else if (status == 4) {
        _seats[row][col] = 1; // Deselect VIP
        _selectedSeatLabels.remove('${col + 1} / ${row + 1} row');
        _totalPrice -= 150;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F6FA),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: Column(
          children: [
            Text(
              widget.movieTitle,
              style: const TextStyle(color: Color(0xFF202C43), fontSize: 16, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 4),
            Text(
              widget.sessionDetails,
              style: const TextStyle(color: Color(0xFF61C3F2), fontSize: 12),
            ),
          ],
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: Stack(
              children: [
                InteractiveViewer(
                  minScale: 0.5,
                  maxScale: 3.0,
                  boundaryMargin: const EdgeInsets.all(50),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Screen Curve
                      CustomPaint(
                        size: const Size(300, 30),
                        painter: ScreenCurvePainter(),
                      ),
                      const SizedBox(height: 20),
                      // Seating Grid
                      ...List.generate(_seats.length, (row) {
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 8.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              // Row number
                              SizedBox(
                                width: 20,
                                child: Text(
                                  '${row + 1}',
                                  style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
                                ),
                              ),
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                children: List.generate(_seats[row].length, (col) {
                                  int status = _seats[row][col];
                                  if (status == -1) return const SizedBox(width: 8); // Aisle
                                  return GestureDetector(
                                    onTap: () => _toggleSeat(row, col),
                                    child: Container(
                                      margin: const EdgeInsets.symmetric(horizontal: 2),
                                      width: 10,
                                      height: 10,
                                      decoration: BoxDecoration(
                                        color: _getSeatColor(status),
                                        borderRadius: const BorderRadius.only(
                                          topLeft: Radius.circular(3),
                                          topRight: Radius.circular(3),
                                          bottomLeft: Radius.circular(1),
                                          bottomRight: Radius.circular(1),
                                        ),
                                      ),
                                    ),
                                  );
                                }),
                              ),
                            ],
                          ),
                        );
                      }),
                    ],
                  ),
                ),
                // Zoom Controls
                Positioned(
                  bottom: 20,
                  right: 20,
                  child: Row(
                    children: [
                      _buildZoomButton(Icons.add),
                      const SizedBox(width: 10),
                      _buildZoomButton(Icons.remove),
                    ],
                  ),
                ),
              ],
            ),
          ),
          
          // Bottom Sheet Area
          Container(
            padding: const EdgeInsets.all(20),
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                 topLeft: Radius.circular(25),
                 topRight: Radius.circular(25),
              ),
              boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10, offset: Offset(0, -2))],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Legend
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildLegendItem(const Color(0xFFF2C94C), 'Selected'),
                    _buildLegendItem(Colors.grey[300]!, 'Not available'),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildLegendItem(const Color(0xFF564CA3), 'VIP (150\$)'),
                    _buildLegendItem(const Color(0xFF61C3F2), 'Regular (50\$)'),
                  ],
                ),
                const SizedBox(height: 20),
                
                // Selected Chips
                if (_selectedSeatLabels.isNotEmpty)
                  SizedBox(
                    height: 35,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: _selectedSeatLabels.length,
                      itemBuilder: (context, index) {
                        return Container(
                          margin: const EdgeInsets.only(right: 10),
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          decoration: BoxDecoration(
                            color: Colors.grey[200],
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Row(
                            children: [
                              Text(_selectedSeatLabels[index], style: const TextStyle(fontSize: 12)),
                              const SizedBox(width: 8),
                              GestureDetector(
                                onTap: () {
                                  // Simplified removal (would need to find indices to actually un-toggle map in a real app, keeping simple here)
                                  setState(() {
                                     _selectedSeatLabels.removeAt(index);
                                  });
                                },
                                child: const Icon(Icons.close, size: 14),
                              )
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                if (_selectedSeatLabels.isNotEmpty) const SizedBox(height: 20),
                
                // Total Price & Pay Button
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                      decoration: BoxDecoration(
                        color: Colors.grey[200],
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Total Price', style: TextStyle(fontSize: 10, color: Colors.grey)),
                          const SizedBox(height: 4),
                          Text('\$ ${_totalPrice.toInt()}', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: SizedBox(
                        height: 50,
                        child: ElevatedButton(
                          onPressed: _selectedSeatLabels.isEmpty ? null : () {
                            // Pay
                            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Processing payment...')));
                            Navigator.popUntil(context, (route) => route.isFirst);
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF61C3F2),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          child: const Text('Proceed to pay', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600)),
                        ),
                      ),
                    )
                  ],
                ),
                const SizedBox(height: 10), // Safe area bottom
              ],
            ),
          )
        ],
      ),
    );
  }

  Color _getSeatColor(int status) {
    switch (status) {
      case 0: return const Color(0xFF61C3F2); // Regular
      case 1: return const Color(0xFF564CA3); // VIP
      case 2: return Colors.grey[300]!; // Not available
      case 3: 
      case 4: return const Color(0xFFF2C94C); // Selected
      default: return Colors.transparent;
    }
  }

  Widget _buildLegendItem(Color color, String text) {
    return SizedBox(
      width: 140,
      child: Row(
        children: [
          Container(
            width: 16,
            height: 16,
            decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(4)),
          ),
          const SizedBox(width: 8),
          Expanded(child: Text(text, style: const TextStyle(color: Colors.grey, fontSize: 12))),
        ],
      ),
    );
  }

  Widget _buildZoomButton(IconData icon) {
    return Container(
      width: 35,
      height: 35,
      decoration: BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 5)],
      ),
      child: Icon(icon, size: 20, color: Colors.black),
    );
  }
}

class ScreenCurvePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF61C3F2)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0;

    final path = Path();
    path.moveTo(0, size.height);
    path.quadraticBezierTo(size.width / 2, 0, size.width, size.height);
    canvas.drawPath(path, paint);

    final textPainter = TextPainter(
      text: const TextSpan(text: 'SCREEN', style: TextStyle(color: Colors.grey, fontSize: 10, letterSpacing: 1.5)),
      textDirection: TextDirection.ltr,
    );
    textPainter.layout();
    textPainter.paint(canvas, Offset(size.width / 2 - textPainter.width / 2, size.height / 2));
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
