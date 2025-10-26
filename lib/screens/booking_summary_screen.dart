import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

class BookingSummaryScreen extends StatefulWidget {
  const BookingSummaryScreen({Key? key}) : super(key: key);

  @override
  State<BookingSummaryScreen> createState() => _BookingSummaryScreenState();
}

class _BookingSummaryScreenState extends State<BookingSummaryScreen> {
  final TextEditingController _specialRequestsController =
      TextEditingController();
  final TextEditingController _promoCodeController = TextEditingController();
  bool _promoApplied = false;
  double _promoDiscount = 0.0;

  // Mock booking data
  final Map<String, dynamic> _bookingData = {
    'hotel': {
      'name': 'Grand Plaza Hotel',
      'location': 'New York, USA',
      'image': 'https://picsum.photos/400/300?random=1',
    },
    'rooms': [
      {
        'name': 'Deluxe Room',
        'type': '1 King Bed',
        'guests': 2,
        'price': 199,
        'quantity': 1,
      },
      {
        'name': 'Standard Room',
        'type': '2 Queen Beds',
        'guests': 4,
        'price': 159,
        'quantity': 2,
      },
    ],
    'dates': {
      'checkIn': DateTime.now().add(const Duration(days: 7)),
      'checkOut': DateTime.now().add(const Duration(days: 10)),
    },
    'guests': {
      'adults': 4,
      'children': 2,
      'childrenAges': [5, 8],
    },
    'priceDetails': {
      'roomTotal': 517, // (199 * 1) + (159 * 2)
      'taxes': 77.55, // 15% of room total
      'serviceFee': 25.0,
      'resortFee': 30.0,
    },
  };

  @override
  void initState() {
    super.initState();
    _calculateTotal();
  }

  @override
  void dispose() {
    _specialRequestsController.dispose();
    _promoCodeController.dispose();
    super.dispose();
  }

  void _calculateTotal() {
    // Total calculation is done in the getter
  }

  double get _subTotal {
    return _bookingData['priceDetails']['roomTotal'] +
        _bookingData['priceDetails']['serviceFee'] +
        _bookingData['priceDetails']['resortFee'];
  }

  double get _taxAmount {
    return _bookingData['priceDetails']['taxes'];
  }

  double get _total {
    double total = _subTotal + _taxAmount;
    if (_promoApplied) {
      total -= _promoDiscount;
    }
    return total;
  }

  int get _totalNights {
    final checkIn = _bookingData['dates']['checkIn'] as DateTime;
    final checkOut = _bookingData['dates']['checkOut'] as DateTime;
    return checkOut.difference(checkIn).inDays;
  }

  void _applyPromoCode() {
    final code = _promoCodeController.text.trim().toUpperCase();
    if (code.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter a promo code'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    // Mock promo code validation
    if (code == 'SAVE10') {
      setState(() {
        _promoApplied = true;
        _promoDiscount = _subTotal * 0.10; // 10% discount
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Promo code applied! 10% discount added.'),
          backgroundColor: Colors.green,
        ),
      );
    } else if (code == 'WELCOME20') {
      setState(() {
        _promoApplied = true;
        _promoDiscount = _subTotal * 0.20; // 20% discount
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Promo code applied! 20% discount added.'),
          backgroundColor: Colors.green,
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Invalid promo code'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  void _removePromoCode() {
    setState(() {
      _promoApplied = false;
      _promoDiscount = 0.0;
      _promoCodeController.clear();
    });
  }

  void _proceedToPayment() {
    // Validate booking
    if (_specialRequestsController.text.length > 500) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Special requests cannot exceed 500 characters'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    // Navigate to payment screen
    Navigator.pushNamed(context, '/payment');
  }

  void _editSection(String section) {
    switch (section) {
      case 'dates':
        _showDateEditDialog();
        break;
      case 'guests':
        _showGuestEditDialog();
        break;
      case 'rooms':
        Navigator.pop(context); // Go back to room selection
        break;
      case 'hotel':
        Navigator.pop(context); // Go back to hotel details
        break;
    }
  }

  void _showDateEditDialog() async {
    DateTime? newCheckIn = _bookingData['dates']['checkIn'];
    DateTime? newCheckOut = _bookingData['dates']['checkOut'];

    await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Edit Dates'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              title: const Text('Check-in Date'),
              subtitle: Text(DateFormat('MMM dd, yyyy').format(newCheckIn!)),
              trailing: const Icon(Icons.calendar_today),
              onTap: () async {
                final DateTime? picked = await showDatePicker(
                  context: context,
                  initialDate: newCheckIn,
                  firstDate: DateTime.now(),
                  lastDate: DateTime(DateTime.now().year + 1),
                );
                if (picked != null) {
                  newCheckIn = picked;
                  if (newCheckOut != null &&
                      newCheckOut!
                          .isBefore(newCheckIn!.add(const Duration(days: 1)))) {
                    newCheckOut = newCheckIn!.add(const Duration(days: 1));
                  }
                  // Update the dialog state
                  if (context.mounted) {
                    Navigator.pop(context);
                    _showDateEditDialog();
                  }
                }
              },
            ),
            ListTile(
              title: const Text('Check-out Date'),
              subtitle: Text(DateFormat('MMM dd, yyyy').format(newCheckOut!)),
              trailing: const Icon(Icons.calendar_today),
              onTap: () async {
                final DateTime? picked = await showDatePicker(
                  context: context,
                  initialDate: newCheckOut!,
                  firstDate: newCheckIn!.add(const Duration(days: 1)),
                  lastDate: DateTime(DateTime.now().year + 1),
                );
                if (picked != null) {
                  newCheckOut = picked;
                  // Update the dialog state
                  if (context.mounted) {
                    Navigator.pop(context);
                    _showDateEditDialog();
                  }
                }
              },
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() {
                _bookingData['dates']['checkIn'] = newCheckIn;
                _bookingData['dates']['checkOut'] = newCheckOut;
              });
              Navigator.pop(context);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  void _showGuestEditDialog() {
    int adults = _bookingData['guests']['adults'];
    int children = _bookingData['guests']['children'];

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) {
          return AlertDialog(
            title: const Text('Edit Guests'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildGuestCounterDialog(
                  label: 'Adults',
                  count: adults,
                  onIncrement: () => setDialogState(() => adults++),
                  onDecrement: () {
                    if (adults > 1) setDialogState(() => adults--);
                  },
                ),
                const SizedBox(height: 16),
                _buildGuestCounterDialog(
                  label: 'Children',
                  count: children,
                  onIncrement: () => setDialogState(() => children++),
                  onDecrement: () {
                    if (children > 0) setDialogState(() => children--);
                  },
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Cancel'),
              ),
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    _bookingData['guests']['adults'] = adults;
                    _bookingData['guests']['children'] = children;
                  });
                  Navigator.pop(context);
                },
                child: const Text('Save'),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildGuestCounterDialog({
    required String label,
    required int count,
    required VoidCallback onIncrement,
    required VoidCallback onDecrement,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
        Row(
          children: [
            CircleAvatar(
              radius: 16,
              backgroundColor: Colors.grey[200],
              child: IconButton(
                padding: EdgeInsets.zero,
                icon: const Icon(Icons.remove, size: 14),
                onPressed: onDecrement,
              ),
            ),
            const SizedBox(width: 12),
            Text(
              count.toString(),
              style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(width: 12),
            CircleAvatar(
              radius: 16,
              backgroundColor: Colors.grey[200],
              child: IconButton(
                padding: EdgeInsets.zero,
                icon: const Icon(Icons.add, size: 14),
                onPressed: onIncrement,
              ),
            ),
          ],
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Booking Summary',
          style: GoogleFonts.poppins(
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black87),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Hotel Details
            _buildHotelSection(),
            const SizedBox(height: 20),

            // Dates Section
            _buildDatesSection(),
            const SizedBox(height: 20),

            // Guests Section
            _buildGuestsSection(),
            const SizedBox(height: 20),

            // Rooms Section
            _buildRoomsSection(),
            const SizedBox(height: 20),

            // Special Requests
            _buildSpecialRequestsSection(),
            const SizedBox(height: 20),

            // Promo Code
            _buildPromoCodeSection(),
            const SizedBox(height: 20),

            // Price Breakdown
            _buildPriceBreakdownSection(),
            const SizedBox(height: 20),

            // Cancellation Policy
            _buildCancellationPolicySection(),
            const SizedBox(height: 30),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomActionBar(),
    );
  }

  Widget _buildHotelSection() {
    final hotel = _bookingData['hotel'];
    return _buildSection(
      title: 'Hotel',
      onEdit: () => _editSection('hotel'),
      child: Row(
        children: [
          Container(
            width: 80,
            height: 80,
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
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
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
                const SizedBox(height: 8),
                Text(
                  '$_totalNights night${_totalNights > 1 ? 's' : ''}',
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    color: const Color(0xFF2196F3),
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

  Widget _buildDatesSection() {
    final dates = _bookingData['dates'];
    final checkIn = dates['checkIn'] as DateTime;
    final checkOut = dates['checkOut'] as DateTime;

    return _buildSection(
      title: 'Dates',
      onEdit: () => _editSection('dates'),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Expanded(
            child: Column(
              children: [
                Text(
                  'Check-in',
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: Colors.grey[600],
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  DateFormat('MMM dd').format(checkIn),
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  DateFormat('yyyy').format(checkIn),
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
          Container(
            width: 40,
            height: 1,
            color: Colors.grey[300],
          ),
          Expanded(
            child: Column(
              children: [
                Text(
                  'Check-out',
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: Colors.grey[600],
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  DateFormat('MMM dd').format(checkOut),
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  DateFormat('yyyy').format(checkOut),
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGuestsSection() {
    final guests = _bookingData['guests'];
    final totalGuests = guests['adults'] + guests['children'];

    return _buildSection(
      title: 'Guests',
      onEdit: () => _editSection('guests'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '$totalGuests Guest${totalGuests > 1 ? 's' : ''}',
            style: GoogleFonts.poppins(
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            '${guests['adults']} Adult${guests['adults'] > 1 ? 's' : ''}'
            '${guests['children'] > 0 ? ', ${guests['children']} Child${guests['children'] > 1 ? 'ren' : ''}' : ''}',
            style: GoogleFonts.poppins(
              fontSize: 14,
              color: Colors.grey[600],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRoomsSection() {
    final rooms = _bookingData['rooms'] as List;

    return _buildSection(
      title: 'Rooms',
      onEdit: () => _editSection('rooms'),
      child: Column(
        children: rooms.map<Widget>((room) {
          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.grey[50],
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        room['name'],
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '${room['type']} • ${room['guests']} Guest${room['guests'] > 1 ? 's' : ''}',
                        style: GoogleFonts.poppins(
                          fontSize: 12,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ),
                Text(
                  '${room['quantity']} x \$${room['price']}',
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildSpecialRequestsSection() {
    return _buildSection(
      title: 'Special Requests',
      showEdit: false,
      child: TextField(
        controller: _specialRequestsController,
        maxLines: 3,
        maxLength: 500,
        decoration: InputDecoration(
          hintText: 'Any special requests or preferences...',
          hintStyle: GoogleFonts.poppins(color: Colors.grey[500]),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(color: Colors.grey[300]!),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: Color(0xFF2196F3)),
          ),
        ),
      ),
    );
  }

  Widget _buildPromoCodeSection() {
    return _buildSection(
      title: 'Promo Code',
      showEdit: false,
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _promoCodeController,
                  decoration: InputDecoration(
                    hintText: 'Enter promo code',
                    hintStyle: GoogleFonts.poppins(color: Colors.grey[500]),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide(color: Colors.grey[300]!),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: const BorderSide(color: Color(0xFF2196F3)),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              ElevatedButton(
                onPressed: _promoApplied ? _removePromoCode : _applyPromoCode,
                style: ElevatedButton.styleFrom(
                  backgroundColor:
                      _promoApplied ? Colors.green : const Color(0xFF2196F3),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: Text(
                  _promoApplied ? 'Remove' : 'Apply',
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          if (_promoApplied) ...[
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(Icons.check_circle, color: Colors.green, size: 16),
                const SizedBox(width: 4),
                Text(
                  'Promo code applied! -\$${_promoDiscount.toStringAsFixed(2)}',
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: Colors.green,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildPriceBreakdownSection() {
    return _buildSection(
      title: 'Price Breakdown',
      showEdit: false,
      child: Column(
        children: [
          _buildPriceRow(
              'Room Total', '\$${_bookingData['priceDetails']['roomTotal']}'),
          _buildPriceRow(
              'Service Fee', '\$${_bookingData['priceDetails']['serviceFee']}'),
          _buildPriceRow(
              'Resort Fee', '\$${_bookingData['priceDetails']['resortFee']}'),
          _buildPriceRow('Subtotal', '\$${_subTotal.toStringAsFixed(2)}'),
          _buildPriceRow('Taxes & Fees', '\$${_taxAmount.toStringAsFixed(2)}'),
          if (_promoApplied)
            _buildPriceRow(
                'Promo Discount', '-\$${_promoDiscount.toStringAsFixed(2)}',
                isDiscount: true),
          const Divider(),
          _buildPriceRow(
            'Total',
            '\$${_total.toStringAsFixed(2)}',
            isTotal: true,
          ),
        ],
      ),
    );
  }

  Widget _buildPriceRow(String label, String value,
      {bool isTotal = false, bool isDiscount = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: GoogleFonts.poppins(
              fontSize: isTotal ? 16 : 14,
              fontWeight: isTotal ? FontWeight.w600 : FontWeight.w400,
              color: isDiscount ? Colors.green : Colors.grey[700],
            ),
          ),
          Text(
            value,
            style: GoogleFonts.poppins(
              fontSize: isTotal ? 18 : 14,
              fontWeight: isTotal ? FontWeight.w700 : FontWeight.w500,
              color: isTotal
                  ? const Color(0xFF2196F3)
                  : (isDiscount ? Colors.green : Colors.black87),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCancellationPolicySection() {
    return _buildSection(
      title: 'Cancellation Policy',
      showEdit: false,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.info_outline, color: Colors.orange[600], size: 16),
              const SizedBox(width: 4),
              Text(
                'Free cancellation until ${DateFormat('MMM dd, yyyy').format(DateTime.now().add(const Duration(days: 2)))}',
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Colors.orange[600],
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            'Cancel by ${DateFormat('MMM dd, yyyy').format(DateTime.now().add(const Duration(days: 2)))} at 11:59 PM local time for a full refund. '
            'After this date, charges may apply.',
            style: GoogleFonts.poppins(
              fontSize: 12,
              color: Colors.grey[600],
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSection({
    required String title,
    required Widget child,
    VoidCallback? onEdit,
    bool showEdit = true,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 4,
            offset: Offset(0, 2),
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
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
              if (showEdit && onEdit != null)
                GestureDetector(
                  onTap: onEdit,
                  child: Text(
                    'Edit',
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      color: const Color(0xFF2196F3),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }

  Widget _buildBottomActionBar() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 8,
            offset: Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        child: Row(
          children: [
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Total',
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      color: Colors.grey[600],
                    ),
                  ),
                  Text(
                    '\$${_total.toStringAsFixed(2)}',
                    style: GoogleFonts.poppins(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFF2196F3),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: SizedBox(
                height: 50,
                child: ElevatedButton(
                  onPressed: _proceedToPayment,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF2196F3),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 2,
                  ),
                  child: Text(
                    'Proceed to Payment',
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
