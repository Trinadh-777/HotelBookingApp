import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  // User data
  final Map<String, dynamic> _userData = {
    'name': 'Sarah Johnson',
    'email': 'sarah.johnson@email.com',
    'phone': '+1 (555) 123-4567',
    'avatar': 'https://picsum.photos/200/200?random=1',
    'memberSince': DateTime(2023, 1, 15),
    'totalBookings': 12,
    'loyaltyPoints': 4500,
  };

  // Settings state
  bool _darkMode = false;
  bool _pushNotifications = true;
  bool _emailNotifications = true;
  bool _smsNotifications = false;
  String _language = 'English';
  String _currency = 'USD';

  // Mock data
  final List<Booking> _bookings = [
    Booking(
      id: 'HS123456',
      hotelName: 'Grand Plaza Hotel',
      location: 'New York, USA',
      image: 'https://picsum.photos/300/200?random=101',
      checkIn: DateTime.now().subtract(const Duration(days: 30)),
      checkOut: DateTime.now().subtract(const Duration(days: 27)),
      total: 649.55,
      status: 'Completed',
    ),
    Booking(
      id: 'HS789012',
      hotelName: 'Beach Paradise Resort',
      location: 'Miami, USA',
      image: 'https://picsum.photos/300/200?random=102',
      checkIn: DateTime.now().add(const Duration(days: 15)),
      checkOut: DateTime.now().add(const Duration(days: 20)),
      total: 899.00,
      status: 'Upcoming',
    ),
    Booking(
      id: 'HS345678',
      hotelName: 'Mountain View Lodge',
      location: 'Aspen, USA',
      image: 'https://picsum.photos/300/200?random=103',
      checkIn: DateTime.now().subtract(const Duration(days: 90)),
      checkOut: DateTime.now().subtract(const Duration(days: 85)),
      total: 549.99,
      status: 'Completed',
    ),
  ];

  final List<SavedHotel> _savedHotels = [
    SavedHotel(
      id: '1',
      name: 'Luxury City Hotel',
      location: 'Chicago, USA',
      image: 'https://picsum.photos/300/200?random=201',
      price: 299,
      rating: 4.7,
    ),
    SavedHotel(
      id: '2',
      name: 'Ocean View Resort',
      location: 'San Diego, USA',
      image: 'https://picsum.photos/300/200?random=202',
      price: 399,
      rating: 4.9,
    ),
    SavedHotel(
      id: '3',
      name: 'Business Hotel',
      location: 'Boston, USA',
      image: 'https://picsum.photos/300/200?random=203',
      price: 199,
      rating: 4.3,
    ),
  ];

  final List<PaymentMethod> _paymentMethods = [
    PaymentMethod(
      id: '1',
      type: 'Credit Card',
      lastFour: '4242',
      expiryDate: '12/25',
      isDefault: true,
    ),
    PaymentMethod(
      id: '2',
      type: 'PayPal',
      lastFour: 'sarah@email.com',
      expiryDate: '',
      isDefault: false,
    ),
  ];

  void _editProfile() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Edit Profile'),
        content: const Text('Profile editing functionality would open here.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Profile updated successfully!'),
                  backgroundColor: Colors.green,
                ),
              );
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  void _logout() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Logout'),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pushNamedAndRemoveUntil(
                  context, '/login', (route) => false);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
            ),
            child: const Text('Logout'),
          ),
        ],
      ),
    );
  }

  void _addPaymentMethod() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Add payment method functionality'),
        backgroundColor: Colors.blue,
      ),
    );
  }

  void _viewAllBookings() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('View all bookings functionality'),
        backgroundColor: Colors.blue,
      ),
    );
  }

  void _viewAllSavedHotels() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('View all saved hotels functionality'),
        backgroundColor: Colors.blue,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Profile',
          style: GoogleFonts.poppins(
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.edit, color: Color(0xFF2196F3)),
            onPressed: _editProfile,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // User Header
            _buildUserHeader(),
            const SizedBox(height: 24),

            // Personal Information
            _buildPersonalInfoSection(),
            const SizedBox(height: 24),

            // Booking History
            _buildBookingHistorySection(),
            const SizedBox(height: 24),

            // Saved Hotels
            _buildSavedHotelsSection(),
            const SizedBox(height: 24),

            // Payment Methods
            _buildPaymentMethodsSection(),
            const SizedBox(height: 24),

            // Settings
            _buildSettingsSection(),
            const SizedBox(height: 24),

            // Logout Button
            _buildLogoutButton(),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _buildUserHeader() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 40,
            backgroundImage: NetworkImage(_userData['avatar']),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _userData['name'],
                  style: GoogleFonts.poppins(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  _userData['email'],
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    color: Colors.grey[600],
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    _buildStatItem(
                        'Bookings', _userData['totalBookings'].toString()),
                    _buildStatItem(
                        'Points', _userData['loyaltyPoints'].toString()),
                    _buildStatItem(
                        'Member since',
                        DateFormat('MMM yyyy')
                            .format(_userData['memberSince'])),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(String label, String value) {
    return Expanded(
      child: Column(
        children: [
          Text(
            value,
            style: GoogleFonts.poppins(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF2196F3),
            ),
          ),
          Text(
            label,
            style: GoogleFonts.poppins(
              fontSize: 10,
              color: Colors.grey[600],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPersonalInfoSection() {
    return _buildSection(
      title: 'Personal Information',
      child: Column(
        children: [
          _buildInfoRow(Icons.person, 'Full Name', _userData['name']),
          _buildInfoRow(Icons.email, 'Email', _userData['email']),
          _buildInfoRow(Icons.phone, 'Phone', _userData['phone']),
          _buildInfoRow(Icons.calendar_today, 'Member Since',
              DateFormat('MMMM dd, yyyy').format(_userData['memberSince'])),
        ],
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: [
          Icon(icon, size: 20, color: Colors.grey[600]),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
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
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBookingHistorySection() {
    return _buildSection(
      title: 'Booking History',
      trailing: TextButton(
        onPressed: _viewAllBookings,
        child: Text(
          'View All',
          style: GoogleFonts.poppins(
            color: const Color(0xFF2196F3),
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
      child: Column(
        children: _bookings
            .take(2)
            .map((booking) => _buildBookingCard(booking))
            .toList(),
      ),
    );
  }

  Widget _buildBookingCard(Booking booking) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              image: DecorationImage(
                image: NetworkImage(booking.image),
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
                  booking.hotelName,
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  booking.location,
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: Colors.grey[600],
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Text(
                      '${DateFormat('MMM dd').format(booking.checkIn)} - ${DateFormat('MMM dd').format(booking.checkOut)}',
                      style: GoogleFonts.poppins(
                        fontSize: 11,
                        color: Colors.grey[600],
                      ),
                    ),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: _getStatusColor(booking.status).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        booking.status,
                        style: GoogleFonts.poppins(
                          fontSize: 10,
                          color: _getStatusColor(booking.status),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'completed':
        return Colors.green;
      case 'upcoming':
        return Colors.orange;
      case 'cancelled':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  Widget _buildSavedHotelsSection() {
    return _buildSection(
      title: 'Saved Hotels',
      trailing: TextButton(
        onPressed: _viewAllSavedHotels,
        child: Text(
          'View All',
          style: GoogleFonts.poppins(
            color: const Color(0xFF2196F3),
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
      child: SizedBox(
        height: 120,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: _savedHotels.length,
          itemBuilder: (context, index) {
            return Container(
              margin: EdgeInsets.only(
                right: index == _savedHotels.length - 1 ? 0 : 10,
              ),
              child: _buildSavedHotelCard(_savedHotels[index]),
            );
          },
        ),
      ),
    );
  }

  Widget _buildSavedHotelCard(SavedHotel hotel) {
    return Container(
      width: 200,
      child: Card(
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              flex: 2,
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(12),
                    topRight: Radius.circular(12),
                  ),
                  image: DecorationImage(
                    image: NetworkImage(hotel.image),
                    fit: BoxFit.cover,
                  ),
                ),
                child: Stack(
                  children: [
                    Positioned(
                      top: 4,
                      right: 4,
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
                            const Icon(Icons.star,
                                size: 12, color: Colors.amber),
                            const SizedBox(width: 2),
                            Text(
                              hotel.rating.toString(),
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
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      hotel.name,
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      hotel.location,
                      style: GoogleFonts.poppins(
                        fontSize: 10,
                        color: Colors.grey[600],
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const Spacer(),
                    Text(
                      '\$${hotel.price}/night',
                      style: GoogleFonts.poppins(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFF2196F3),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPaymentMethodsSection() {
    return _buildSection(
      title: 'Payment Methods',
      trailing: TextButton(
        onPressed: _addPaymentMethod,
        child: Text(
          'Add New',
          style: GoogleFonts.poppins(
            color: const Color(0xFF2196F3),
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
      child: Column(
        children: _paymentMethods
            .map((method) => _buildPaymentMethodCard(method))
            .toList(),
      ),
    );
  }

  Widget _buildPaymentMethodCard(PaymentMethod method) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Icon(
            method.type == 'Credit Card' ? Icons.credit_card : Icons.payment,
            size: 24,
            color: const Color(0xFF2196F3),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  method.type,
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  method.type == 'Credit Card'
                      ? '•••• ${method.lastFour}'
                      : method.lastFour,
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
          if (method.isDefault)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(
                color: const Color(0xFF2196F3).withOpacity(0.1),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                'Default',
                style: GoogleFonts.poppins(
                  fontSize: 10,
                  color: const Color(0xFF2196F3),
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildSettingsSection() {
    return _buildSection(
      title: 'Settings',
      child: Column(
        children: [
          _buildSettingSwitch(
            'Dark Mode',
            'Switch between light and dark theme',
            _darkMode,
            (value) => setState(() => _darkMode = value),
          ),
          _buildSettingSwitch(
            'Push Notifications',
            'Receive push notifications',
            _pushNotifications,
            (value) => setState(() => _pushNotifications = value),
          ),
          _buildSettingSwitch(
            'Email Notifications',
            'Receive email updates',
            _emailNotifications,
            (value) => setState(() => _emailNotifications = value),
          ),
          _buildSettingSwitch(
            'SMS Notifications',
            'Receive text messages',
            _smsNotifications,
            (value) => setState(() => _smsNotifications = value),
          ),
          _buildSettingDropdown(
            'Language',
            _language,
            ['English', 'Spanish', 'French', 'German'],
            (value) => setState(() => _language = value!),
          ),
          _buildSettingDropdown(
            'Currency',
            _currency,
            ['USD', 'EUR', 'GBP', 'JPY'],
            (value) => setState(() => _currency = value!),
          ),
        ],
      ),
    );
  }

  Widget _buildSettingSwitch(
      String title, String subtitle, bool value, Function(bool) onChanged) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  subtitle,
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeColor: const Color(0xFF2196F3),
          ),
        ],
      ),
    );
  }

  Widget _buildSettingDropdown(String title, String value, List<String> options,
      Function(String?) onChanged) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Expanded(
            child: Text(
              title,
              style: GoogleFonts.poppins(
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          DropdownButton<String>(
            value: value,
            onChanged: onChanged,
            items: options.map((String option) {
              return DropdownMenuItem<String>(
                value: option,
                child: Text(option),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildLogoutButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: _logout,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.red,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.symmetric(vertical: 16),
        ),
        child: Text(
          'Logout',
          style: GoogleFonts.poppins(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  Widget _buildSection({
    required String title,
    required Widget child,
    Widget? trailing,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 8,
            offset: const Offset(0, 2),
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
                title,
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              trailing ?? const SizedBox.shrink(),
            ],
          ),
          const SizedBox(height: 10),
          child,
        ],
      ),
    );
  }
}

class Booking {
  final String id;
  final String hotelName;
  final String location;
  final String image;
  final DateTime checkIn;
  final DateTime checkOut;
  final double total;
  final String status;

  Booking({
    required this.id,
    required this.hotelName,
    required this.location,
    required this.image,
    required this.checkIn,
    required this.checkOut,
    required this.total,
    required this.status,
  });
}

class SavedHotel {
  final String id;
  final String name;
  final String location;
  final String image;
  final int price;
  final double rating;

  SavedHotel({
    required this.id,
    required this.name,
    required this.location,
    required this.image,
    required this.price,
    required this.rating,
  });
}

class PaymentMethod {
  final String id;
  final String type;
  final String lastFour;
  final String expiryDate;
  final bool isDefault;

  PaymentMethod({
    required this.id,
    required this.type,
    required this.lastFour,
    required this.expiryDate,
    required this.isDefault,
  });
}
