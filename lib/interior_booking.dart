import 'package:flutter/material.dart';

class BookingRequest {
  final String clientName;
  final String projectType;
  final DateTime date;
  final int amount;
  final String status;

  BookingRequest({
    required this.clientName,
    required this.projectType,
    required this.date,
    required this.amount,
    required this.status,
  });
}

class UserProfile {
  final String name;
  final String role;
  final double rating;
  final int totalProjects;
  final int monthlyEarnings;
  final int profileViews;
  final List<BookingRequest> bookings;

  UserProfile({
    required this.name,
    required this.role,
    required this.rating,
    required this.totalProjects,
    required this.monthlyEarnings,
    required this.profileViews,
    required this.bookings,
  });
}

final List<UserProfile> dummyUsers = [
  UserProfile(
    name: "Sanjay Kumar",
    role: "Interior Designer",
    rating: 4.9,
    totalProjects: 24,
    monthlyEarnings: 45200,
    profileViews: 1200,
    bookings: [
      BookingRequest(
        clientName: "Anjali Mehta",
        projectType: "Living Room Design",
        date: DateTime(2025, 10, 5),
        amount: 25000,
        status: "Pending",
      ),
      BookingRequest(
        clientName: "Rahul Singh",
        projectType: "Bedroom Design",
        date: DateTime(2025, 10, 12),
        amount: 18000,
        status: "Pending",
      ),
    ],
  ),
];

class InteriorBooking extends StatefulWidget {
  @override
  InteriorBookingState createState() => InteriorBookingState();
}

class InteriorBookingState extends State<InteriorBooking> {
  int selectedUserIndex = 0;
  String selectedTab = 'Bookings';

  @override
  Widget build(BuildContext context) {
    final selectedUser = dummyUsers[selectedUserIndex];

    return Scaffold(
      backgroundColor: const Color(0xFFF5EDE0),
      body: Column(
        children: [
          // Top Profile Section
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFFA0491E), Color(0xFFC2753C)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(35),
                bottomRight: Radius.circular(35),
              ),
            ),
            padding: const EdgeInsets.only(top: 60, left: 20, right: 20, bottom: 25),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const CircleAvatar(
                  radius: 35,
                  backgroundImage: AssetImage('assets/profile_placeholder.png'),
                ),
                const SizedBox(width: 15),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      selectedUser.name,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      selectedUser.role,
                      style: const TextStyle(
                        color: Color(0xFFFFE6C7),
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        const Icon(Icons.star, color: Colors.amber, size: 18),
                        Text(
                          '${selectedUser.rating}',
                          style: const TextStyle(
                              color: Colors.white, fontWeight: FontWeight.w600),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          '${selectedUser.totalProjects} Projects',
                          style: const TextStyle(color: Colors.white70),
                        ),
                      ],
                    ),
                  ],
                ),
                const Spacer(),
                IconButton(
                  icon: const Icon(Icons.more_vert, color: Colors.white),
                  onPressed: () {},
                )
              ],
            ),
          ),

          // Stats Row
          Container(
            transform: Matrix4.translationValues(0, -20, 0),
            margin: const EdgeInsets.symmetric(horizontal: 16),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(22),
              boxShadow: [
                BoxShadow(
                  color: Colors.brown.shade100,
                  blurRadius: 8,
                  offset: const Offset(0, 3),
                )
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _infoBox(
                    icon: Icons.work_outline,
                    label: "Projects",
                    value: '${selectedUser.totalProjects}'),
                _infoBox(
                    icon: Icons.monetization_on_outlined,
                    label: "Earnings",
                    value: "₹${selectedUser.monthlyEarnings}"),
                _infoBox(
                    icon: Icons.visibility_outlined,
                    label: "Views",
                    value:
                        '${(selectedUser.profileViews / 1000).toStringAsFixed(1)}k'),
              ],
            ),
          ),

          // Tabs
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: const Color(0xFFEAD9C6),
              borderRadius: BorderRadius.circular(40),
            ),
            child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _tabButton('Portfolio'),
                  _tabButton('Bookings'),
                ]),
          ),

          const SizedBox(height: 6),

          // Bookings or Portfolio
          Expanded(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              child: selectedTab == 'Bookings'
                  ? _bookingsList(selectedUser)
                  : const Center(
                      child: Text(
                        "Portfolio View (Coming Soon)",
                        style: TextStyle(color: Colors.grey),
                      ),
                    ),
            ),
          ),
        ],
      ),

      // Bottom Navigation
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: const Color(0xFFA0491E),
        unselectedItemColor: Colors.brown[300],
        type: BottomNavigationBarType.fixed,
        currentIndex: 2,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: "Search"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
          BottomNavigationBarItem(icon: Icon(Icons.location_on), label: "State"),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: "Cart"),
        ],
      ),
    );
  }

  Widget _infoBox(
      {required IconData icon, required String label, required String value}) {
    return Column(
      children: [
        Icon(icon, color: const Color(0xFFA0491E), size: 26),
        const SizedBox(height: 6),
        Text(
          value,
          style: const TextStyle(
              color: Color(0xFFA0491E), fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(color: Colors.black54, fontSize: 13),
        ),
      ],
    );
  }

  Widget _tabButton(String title) {
    final bool selected = selectedTab == title;
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedTab = title;
        });
      },
      child: Container(
        width: 140,
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: selected ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(40),
          boxShadow: selected
              ? [
                  const BoxShadow(
                    color: Colors.white,
                    blurRadius: 4,
                    offset: Offset(0, 2),
                  )
                ]
              : [],
        ),
        child: Center(
          child: Text(
            title,
            style: TextStyle(
              color: selected ? const Color(0xFFA0491E) : Colors.grey[700],
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ),
    );
  }

  Widget _bookingsList(UserProfile selectedUser) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemCount: selectedUser.bookings.length,
      itemBuilder: (context, index) {
        final booking = selectedUser.bookings[index];
        return Card(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          elevation: 3,
          color: const Color(0xFFFFF7EF),
          margin: const EdgeInsets.symmetric(vertical: 8),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  Text(
                    booking.clientName,
                    style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: const Color(0xFFD8B595),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      booking.status,
                      style: const TextStyle(
                          color: Color(0xFFA0491E),
                          fontWeight: FontWeight.w700,
                          fontSize: 13),
                    ),
                  ),
                ]),
                const SizedBox(height: 5),
                Text(
                  booking.projectType,
                  style: const TextStyle(color: Colors.black54),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    const Icon(Icons.calendar_today, size: 16, color: Colors.brown),
                    const SizedBox(width: 6),
                    Text(
                      "${booking.date.day} ${_monthToString(booking.date.month)}, ${booking.date.year}",
                      style: const TextStyle(color: Colors.black87),
                    ),
                    const Spacer(),
                    Text(
                      "₹${booking.amount}",
                      style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                          color: Color(0xFFA0491E)),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    OutlinedButton(
                      onPressed: () {},
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: Color(0xFFA0491E)),
                        foregroundColor: const Color(0xFFA0491E),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30)),
                      ),
                      child: const Text("Decline"),
                    ),
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFA0491E),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30)),
                        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                      ),
                      child: const Text("Accept",
                          style: TextStyle(fontWeight: FontWeight.bold)),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  static String _monthToString(int month) {
    const months = [
      '',
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec'
    ];
    return months[month];
  }
}
