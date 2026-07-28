import 'package:flutter/material.dart';
import 'seat_mapping_screen.dart';

class TicketSelectionScreen extends StatefulWidget {
  final String movieTitle;
  final String releaseDate;

  const TicketSelectionScreen({
    Key? key,
    required this.movieTitle,
    required this.releaseDate,
  }) : super(key: key);

  @override
  _TicketSelectionScreenState createState() => _TicketSelectionScreenState();
}

class _TicketSelectionScreenState extends State<TicketSelectionScreen> {
  int _selectedDateIndex = 0;
  int _selectedHallIndex = 0;

  final List<String> dates = ['5 Mar', '6 Mar', '7 Mar', '8 Mar', '9 Mar'];
  final List<Map<String, String>> halls = [
    {
      'time': '12:30',
      'hall': 'Cinetech + Hall 1',
      'price': '50\$',
      'bonus': '2500',
    },
    {
      'time': '13:30',
      'hall': 'Cinetech + Hall 2',
      'price': '75\$',
      'bonus': '3000',
    },
  ];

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
              'In Theaters ${widget.releaseDate}',
              style: const TextStyle(color: Color(0xFF61C3F2), fontSize: 12),
            ),
          ],
        ),
        centerTitle: true,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 20),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              'Date',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF202C43)),
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 35,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: dates.length,
              itemBuilder: (context, index) {
                bool isSelected = _selectedDateIndex == index;
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      _selectedDateIndex = index;
                    });
                  },
                  child: Container(
                    margin: const EdgeInsets.only(right: 12),
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: isSelected ? const Color(0xFF61C3F2) : const Color(0xFFE5E5EA).withOpacity(0.5),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      dates[index],
                      style: TextStyle(
                        color: isSelected ? Colors.white : const Color(0xFF202C43),
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 30),
          SizedBox(
            height: 220,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: halls.length,
              itemBuilder: (context, index) {
                bool isSelected = _selectedHallIndex == index;
                final hall = halls[index];
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      _selectedHallIndex = index;
                    });
                  },
                  child: Container(
                    width: 250,
                    margin: const EdgeInsets.only(right: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        RichText(
                          text: TextSpan(
                            text: '${hall['time']} ',
                            style: const TextStyle(color: Color(0xFF202C43), fontWeight: FontWeight.bold),
                            children: [
                              TextSpan(
                                text: hall['hall'],
                                style: const TextStyle(color: Colors.grey, fontWeight: FontWeight.normal),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 8),
                        Container(
                          height: 140,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: isSelected ? const Color(0xFF61C3F2) : Colors.transparent,
                              width: 2,
                            ),
                          ),
                          child: Center(
                            // Minimalist mock representation of the hall seating graphic
                            child: Icon(Icons.event_seat, size: 40, color: Colors.grey[300]),
                          ),
                        ),
                        const SizedBox(height: 12),
                        RichText(
                          text: TextSpan(
                            text: 'From ',
                            style: const TextStyle(color: Colors.grey, fontSize: 12),
                            children: [
                              TextSpan(
                                text: '${hall['price']} ',
                                style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
                              ),
                              const TextSpan(text: 'or '),
                              TextSpan(
                                text: '${hall['bonus']} bonus',
                                style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          const Spacer(),
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => SeatMappingScreen(
                        movieTitle: widget.movieTitle,
                        sessionDetails: 'March ${dates[_selectedDateIndex].split(' ')[0]}, 2021 | ${halls[_selectedHallIndex]['time']} Hall ${_selectedHallIndex + 1}',
                      ),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF61C3F2), // Light blue from design
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: const Text('Select Seats', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600)),
              ),
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
