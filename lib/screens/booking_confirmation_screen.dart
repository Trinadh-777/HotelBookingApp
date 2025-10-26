import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:confetti/confetti.dart';

class BookingConfirmationScreen extends StatefulWidget {
  const BookingConfirmationScreen({Key? key}) : super(key: key);

  @override
  State<BookingConfirmationScreen> createState() =>
      _BookingConfirmationScreenState();
}

class _BookingConfirmationScreenState extends State<BookingConfirmationScreen> {
  late ConfettiController _confettiController;
  final List<Activity> _suggestedActivities = [
    Activity(
      name: 'City Tour',
      description: 'Explore the city landmarks',
      price: 45,
      image: 'https://picsum.photos/200/150?random=201',
      duration: '3 hours',
      rating: 4.8,
    ),
    Activity(
      name: 'Spa Package',
      description: 'Relaxing spa treatment',
      price: 89,
      image: 'https://picsum.photos/200/150?random=202',
      duration: '2 hours',
      rating: 4.9,
    ),
    Activity(
      name: 'Fine Dining',
      description: 'Gourmet dinner experience',
      price: 120,
      image: 'https://picsum.photos/200/150?random=203',
      duration: '2 hours',
      rating: 4.7,
    ),
    Activity(
      name: 'Adventure Park',
      description: 'Thrilling outdoor activities',
      price: 65,
      image: 'https://picsum.photos/200/150?random=204',
      duration: '4 hours',
      rating: 4.6,
    ),
  ];

  // Mock booking data
  final Map<String, dynamic> _bookingData = {
    'referenceNumber': 'HS${DateTime.now().millisecondsSinceEpoch}',
    'hotel': {
      'name': 'Grand Plaza Hotel',
      'location': '123 Luxury Street, New York, NY 10001',
      'image': 'https://picsum.photos/400/300?random=1',
      'phone': '+1 (555) 123-4567',
      'email': 'info@grandplazahotel.com',
    },
    'rooms': [
      {
        'name': 'Deluxe Room',
        'type': '1 King Bed',
        'guests': 2,
        'price': 199,
        'quantity': 1,
      },
    ],
    'dates': {
      'checkIn': DateTime.now().add(const Duration(days: 7)),
      'checkOut': DateTime.now().add(const Duration(days: 10)),
    },
    'guests': {
      'adults': 2,
      'children': 0,
    },
    'priceDetails': {
      'total': 649.55,
      'subtotal': 517.0,
      'taxes': 77.55,
      'serviceFee': 25.0,
      'resortFee': 30.0,
    },
  };

  @override
  void initState() {
    super.initState();
    _confettiController =
        ConfettiController(duration: const Duration(seconds: 5));
    _startConfetti();
  }

  @override
  void dispose() {
    _confettiController.dispose();
    super.dispose();
  }

  void _startConfetti() {
    Future.delayed(const Duration(milliseconds: 500), () {
      _confettiController.play();
    });
  }

  void _downloadTicket() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Downloading your ticket...'),
        backgroundColor: Colors.green,
      ),
    );

    // Simulate download
    Future.delayed(const Duration(seconds: 2), () {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Ticket downloaded successfully!'),
          backgroundColor: Colors.green,
        ),
      );
    });
  }

  void _shareBooking() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Share options opened'),
        backgroundColor: Colors.blue,
      ),
    );
  }

  void _addToCalendar() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Added to your calendar'),
        backgroundColor: Colors.green,
      ),
    );
  }

  void _bookActivity(Activity activity) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Book ${activity.name}'),
        content: Text(
            'Would you like to book "${activity.name}" for \$${activity.price}?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('${activity.name} booked successfully!'),
                  backgroundColor: Colors.green,
                ),
              );
            },
            child: const Text('Book Now'),
          ),
        ],
      ),
    );
  }

  int get _totalNights {
    final checkIn = _bookingData['dates']['checkIn'] as DateTime;
    final checkOut = _bookingData['dates']['checkOut'] as DateTime;
    return checkOut.difference(checkIn).inDays;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Confetti Animation
          ConfettiWidget(
            confettiController: _confettiController,
            blastDirectionality: BlastDirectionality.explosive,
            shouldLoop: false,
            colors: const [
              Colors.green,
              Colors.blue,
              Colors.pink,
              Colors.orange,
              Colors.purple,
            ],
          ),

          SingleChildScrollView(
            child: Column(
              children: [
                // Success Header
                _buildSuccessHeader(),

                // Booking Details
                _buildBookingDetails(),

                // Action Buttons
                _buildActionButtons(),

                // Suggested Activities
                _buildSuggestedActivities(),

                // Back to Home Button
                _buildBackToHomeButton(),

                const SizedBox(height: 30),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSuccessHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            const Color(0xFF2196F3),
            const Color(0xFF2196F3).withOpacity(0.8),
          ],
        ),
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(30),
          bottomRight: Radius.circular(30),
        ),
      ),
      child: Column(
        children: [
          // Success Icon with Animation
          Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.2),
                  blurRadius: 20,
                  spreadRadius: 5,
                ),
              ],
            ),
            child: const Icon(
              Icons.check,
              size: 50,
              color: Color(0xFF2196F3),
            ),
          ),
          const SizedBox(height: 20),

          // Success Message
          Text(
            'Booking Confirmed!',
            style: GoogleFonts.poppins(
              fontSize: 28,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 8),

          Text(
            'Your reservation has been successfully processed',
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(
              fontSize: 16,
              color: Colors.white.withOpacity(0.9),
            ),
          ),
          const SizedBox(height: 16),

          // Reference Number
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              'Reference: ${_bookingData['referenceNumber']}',
              style: GoogleFonts.poppins(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBookingDetails() {
    final hotel = _bookingData['hotel'];
    final dates = _bookingData['dates'];
    final checkIn = dates['checkIn'] as DateTime;
    final checkOut = dates['checkOut'] as DateTime;

    return Container(
      margin: const EdgeInsets.all(20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Hotel Info
          Row(
            children: [
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  image: DecorationImage(
                    image: NetworkImage(hotel['image']),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      hotel['name'],
                      style: GoogleFonts.poppins(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      hotel['location'],
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Dates
          _buildDetailRow(
            icon: Icons.calendar_today,
            title: 'Dates',
            value:
                '${DateFormat('MMM dd, yyyy').format(checkIn)} - ${DateFormat('MMM dd, yyyy').format(checkOut)}',
            subtitle: '$_totalNights night${_totalNights > 1 ? 's' : ''}',
          ),
          const SizedBox(height: 16),

          // Guests
          _buildDetailRow(
            icon: Icons.people,
            title: 'Guests',
            value:
                '${_bookingData['guests']['adults']} Adult${_bookingData['guests']['adults'] > 1 ? 's' : ''}',
            subtitle: _bookingData['guests']['children'] > 0
                ? '${_bookingData['guests']['children']} Child${_bookingData['guests']['children'] > 1 ? 'ren' : ''}'
                : null,
          ),
          const SizedBox(height: 16),

          // Rooms
          _buildDetailRow(
            icon: Icons.hotel,
            title: 'Rooms',
            value: _bookingData['rooms'][0]['name'],
            subtitle: _bookingData['rooms'][0]['type'],
          ),
          const SizedBox(height: 16),

          // Contact Info
          _buildDetailRow(
            icon: Icons.phone,
            title: 'Hotel Contact',
            value: hotel['phone'],
            subtitle: hotel['email'],
          ),
          const SizedBox(height: 20),

          const Divider(),
          const SizedBox(height: 16),

          // Total Price
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Total Paid',
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                '\$${_bookingData['priceDetails']['total']}',
                style: GoogleFonts.poppins(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: const Color(0xFF2196F3),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDetailRow({
    required IconData icon,
    required String title,
    required String value,
    String? subtitle,
  }) {
    return Row(
      children: [
        Icon(icon, size: 20, color: const Color(0xFF2196F3)),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: GoogleFonts.poppins(
                  fontSize: 12,
                  color: Colors.grey[600],
                ),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
              if (subtitle != null) ...[
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildActionButtons() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          Expanded(
            child: _buildActionButton(
              icon: Icons.download,
              label: 'Download Ticket',
              onPressed: _downloadTicket,
              color: const Color(0xFF2196F3),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _buildActionButton(
              icon: Icons.share,
              label: 'Share Booking',
              onPressed: _shareBooking,
              color: Colors.green,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _buildActionButton(
              icon: Icons.calendar_today,
              label: 'Add to Calendar',
              onPressed: _addToCalendar,
              color: Colors.orange,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required String label,
    required VoidCallback onPressed,
    required Color color,
  }) {
    return Container(
      height: 80,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 2,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 24, color: Colors.white),
            const SizedBox(height: 4),
            Text(
              label,
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                fontSize: 10,
                fontWeight: FontWeight.w500,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSuggestedActivities() {
    return Container(
      margin: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Suggested Activities',
            style: GoogleFonts.poppins(
              fontSize: 20,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Enhance your stay with these experiences',
            style: GoogleFonts.poppins(
              fontSize: 14,
              color: Colors.grey[600],
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 200,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: _suggestedActivities.length,
              itemBuilder: (context, index) {
                final activity = _suggestedActivities[index];
                return Container(
                  width: 160,
                  margin: EdgeInsets.only(
                    right: index == _suggestedActivities.length - 1 ? 0 : 12,
                  ),
                  child: _buildActivityCard(activity),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActivityCard(Activity activity) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Activity Image
          Expanded(
            flex: 2,
            child: Container(
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(12),
                  topRight: Radius.circular(12),
                ),
                image: DecorationImage(
                  image: NetworkImage(activity.image),
                  fit: BoxFit.cover,
                ),
              ),
              child: Stack(
                children: [
                  Positioned(
                    top: 8,
                    right: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: Colors.black54,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.star, size: 12, color: Colors.amber),
                          const SizedBox(width: 2),
                          Text(
                            activity.rating.toString(),
                            style: GoogleFonts.poppins(
                              fontSize: 10,
                              color: Colors.white,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Activity Details
          Expanded(
            flex: 3,
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    activity.name,
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    activity.description,
                    style: GoogleFonts.poppins(
                      fontSize: 10,
                      color: Colors.grey[600],
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const Spacer(),
                  Row(
                    children: [
                      Icon(Icons.schedule, size: 10, color: Colors.grey[600]),
                      const SizedBox(width: 2),
                      Text(
                        activity.duration,
                        style: GoogleFonts.poppins(
                          fontSize: 9,
                          color: Colors.grey[600],
                        ),
                      ),
                      const Spacer(),
                      Text(
                        '\$${activity.price}',
                        style: GoogleFonts.poppins(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: const Color(0xFF2196F3),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  SizedBox(
                    width: double.infinity,
                    height: 24,
                    child: ElevatedButton(
                      onPressed: () => _bookActivity(activity),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF2196F3),
                        padding: EdgeInsets.zero,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(6),
                        ),
                      ),
                      child: Text(
                        'Book Now',
                        style: GoogleFonts.poppins(
                          fontSize: 10,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBackToHomeButton() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      child: SizedBox(
        width: double.infinity,
        height: 50,
        child: ElevatedButton(
          onPressed: () {
            Navigator.pushNamedAndRemoveUntil(
                context, '/home', (route) => false);
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.white,
            foregroundColor: const Color(0xFF2196F3),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: const BorderSide(color: Color(0xFF2196F3), width: 2),
            ),
            elevation: 2,
          ),
          child: Text(
            'Back to Home',
            style: GoogleFonts.poppins(
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}

class Activity {
  final String name;
  final String description;
  final int price;
  final String image;
  final String duration;
  final double rating;

  Activity({
    required this.name,
    required this.description,
    required this.price,
    required this.image,
    required this.duration,
    required this.rating,
  });
}
