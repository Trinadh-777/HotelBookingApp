import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

class RoomSelectionScreen extends StatefulWidget {
  const RoomSelectionScreen({Key? key}) : super(key: key);

  @override
  State<RoomSelectionScreen> createState() => _RoomSelectionScreenState();
}

class _RoomSelectionScreenState extends State<RoomSelectionScreen> {
  final List<Room> _rooms = [
    Room(
      id: '1',
      name: 'Standard Room',
      description: 'Comfortable room with essential amenities',
      price: 129,
      images: [
        'https://picsum.photos/400/300?random=101',
        'https://picsum.photos/400/300?random=102',
      ],
      bedType: '1 Queen Bed',
      capacity: 2,
      amenities: ['WiFi', 'TV', 'AC', 'Coffee Maker'],
      size: '320 sq ft',
      available: 5,
    ),
    Room(
      id: '2',
      name: 'Deluxe Room',
      description: 'Spacious room with premium amenities',
      price: 199,
      images: [
        'https://picsum.photos/400/300?random=103',
        'https://picsum.photos/400/300?random=104',
      ],
      bedType: '1 King Bed',
      capacity: 2,
      amenities: ['WiFi', 'TV', 'AC', 'Mini Bar', 'Safe', 'Balcony'],
      size: '450 sq ft',
      available: 3,
    ),
    Room(
      id: '3',
      name: 'Family Suite',
      description: 'Perfect for families with separate living area',
      price: 299,
      images: [
        'https://picsum.photos/400/300?random=105',
        'https://picsum.photos/400/300?random=106',
      ],
      bedType: '1 King Bed + 1 Sofa Bed',
      capacity: 4,
      amenities: ['WiFi', '2 TVs', 'AC', 'Kitchenette', 'Dining Area'],
      size: '650 sq ft',
      available: 2,
    ),
    Room(
      id: '4',
      name: 'Executive Suite',
      description: 'Luxurious suite with separate bedroom and living room',
      price: 399,
      images: [
        'https://picsum.photos/400/300?random=107',
        'https://picsum.photos/400/300?random=108',
      ],
      bedType: '1 King Bed',
      capacity: 2,
      amenities: [
        'WiFi',
        'TV',
        'AC',
        'Jacuzzi',
        'Mini Bar',
        'Executive Lounge'
      ],
      size: '800 sq ft',
      available: 1,
    ),
    Room(
      id: '5',
      name: 'Presidential Suite',
      description: 'Ultimate luxury with panoramic views',
      price: 699,
      images: [
        'https://picsum.photos/400/300?random=109',
        'https://picsum.photos/400/300?random=110',
      ],
      bedType: '1 King Bed + 1 Queen Bed',
      capacity: 4,
      amenities: [
        'WiFi',
        '3 TVs',
        'AC',
        'Private Pool',
        'Butler Service',
        'Private Gym'
      ],
      size: '1200 sq ft',
      available: 1,
    ),
  ];

  DateTime? _checkInDate;
  DateTime? _checkOutDate;
  int _adultsCount = 2;
  int _childrenCount = 0;
  final Map<String, bool> _selectedRooms = {};
  final Map<String, bool> _expandedRooms = {};
  final Map<String, bool> _comparedRooms = {};

  @override
  void initState() {
    super.initState();
    // Initialize all rooms as not selected and not expanded
    for (var room in _rooms) {
      _selectedRooms[room.id] = false;
      _expandedRooms[room.id] = false;
      _comparedRooms[room.id] = false;
    }
  }

  Future<void> _selectCheckInDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _checkInDate ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(DateTime.now().year + 1),
    );
    if (picked != null && picked != _checkInDate) {
      setState(() {
        _checkInDate = picked;
        // Reset check-out date if it's before check-in
        if (_checkOutDate != null &&
            _checkOutDate!.isBefore(picked.add(const Duration(days: 1)))) {
          _checkOutDate = null;
        }
      });
    }
  }

  Future<void> _selectCheckOutDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _checkOutDate ??
          (_checkInDate?.add(const Duration(days: 1)) ??
              DateTime.now().add(const Duration(days: 1))),
      firstDate: _checkInDate?.add(const Duration(days: 1)) ??
          DateTime.now().add(const Duration(days: 1)),
      lastDate: DateTime(DateTime.now().year + 1),
    );
    if (picked != null && picked != _checkOutDate) {
      setState(() {
        _checkOutDate = picked;
      });
    }
  }

  void _incrementAdults() {
    setState(() {
      _adultsCount++;
    });
  }

  void _decrementAdults() {
    if (_adultsCount > 1) {
      setState(() {
        _adultsCount--;
      });
    }
  }

  void _incrementChildren() {
    setState(() {
      _childrenCount++;
    });
  }

  void _decrementChildren() {
    if (_childrenCount > 0) {
      setState(() {
        _childrenCount--;
      });
    }
  }

  void _toggleRoomSelection(String roomId) {
    setState(() {
      _selectedRooms[roomId] = !_selectedRooms[roomId]!;
    });
  }

  void _toggleRoomExpansion(String roomId) {
    setState(() {
      _expandedRooms[roomId] = !_expandedRooms[roomId]!;
    });
  }

  void _toggleRoomComparison(String roomId) {
    setState(() {
      _comparedRooms[roomId] = !_comparedRooms[roomId]!;
    });
  }

  void _proceedToBooking() {
    final selectedRoomIds = _selectedRooms.entries
        .where((entry) => entry.value)
        .map((entry) => entry.key)
        .toList();

    if (selectedRoomIds.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select at least one room'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    if (_checkInDate == null || _checkOutDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select check-in and check-out dates'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    // Navigate to booking summary
    Navigator.pushNamed(context, '/booking-summary');
  }

  int get _totalNights {
    if (_checkInDate == null || _checkOutDate == null) return 0;
    return _checkOutDate!.difference(_checkInDate!).inDays;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Select Rooms',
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
        actions: [
          if (_comparedRooms.values.any((value) => value))
            IconButton(
              icon: const Icon(Icons.compare, color: Color(0xFF2196F3)),
              onPressed: _showComparisonView,
            ),
        ],
      ),
      body: Column(
        children: [
          // Date and Guest Selection
          _buildDateGuestSelector(),

          // Rooms List
          Expanded(
            child: _buildRoomsList(),
          ),

          // Bottom Action Bar
          _buildActionBar(),
        ],
      ),
    );
  }

  Widget _buildDateGuestSelector() {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          // Date Selection
          Row(
            children: [
              Expanded(
                child: _buildDateField(
                  label: 'Check-in',
                  date: _checkInDate,
                  onTap: _selectCheckInDate,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _buildDateField(
                  label: 'Check-out',
                  date: _checkOutDate,
                  onTap: _selectCheckOutDate,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Nights Counter
          if (_totalNights > 0)
            Text(
              '$_totalNights night${_totalNights > 1 ? 's' : ''}',
              style: GoogleFonts.poppins(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: const Color(0xFF2196F3),
              ),
            ),

          const SizedBox(height: 16),
          const Divider(),
          const SizedBox(height: 16),

          // Guest Counter
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Guests',
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Row(
                children: [
                  // Adults
                  _buildGuestCounter(
                    label: 'Adults',
                    count: _adultsCount,
                    onIncrement: _incrementAdults,
                    onDecrement: _decrementAdults,
                  ),
                  const SizedBox(width: 20),

                  // Children
                  _buildGuestCounter(
                    label: 'Children',
                    count: _childrenCount,
                    onIncrement: _incrementChildren,
                    onDecrement: _decrementChildren,
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDateField({
    required String label,
    required DateTime? date,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey[300]!),
          borderRadius: BorderRadius.circular(8),
        ),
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
            const SizedBox(height: 4),
            Text(
              date != null
                  ? DateFormat('MMM dd, yyyy').format(date)
                  : 'Select date',
              style: GoogleFonts.poppins(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: date != null ? Colors.black87 : Colors.grey[400],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGuestCounter({
    required String label,
    required int count,
    required VoidCallback onIncrement,
    required VoidCallback onDecrement,
  }) {
    return Column(
      children: [
        Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: 12,
            color: Colors.grey[600],
          ),
        ),
        const SizedBox(height: 4),
        Row(
          children: [
            CircleAvatar(
              radius: 12,
              backgroundColor: Colors.grey[200],
              child: IconButton(
                padding: EdgeInsets.zero,
                icon: const Icon(Icons.remove, size: 12),
                onPressed: onDecrement,
              ),
            ),
            const SizedBox(width: 8),
            Text(
              count.toString(),
              style: GoogleFonts.poppins(
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(width: 8),
            CircleAvatar(
              radius: 12,
              backgroundColor: Colors.grey[200],
              child: IconButton(
                padding: EdgeInsets.zero,
                icon: const Icon(Icons.add, size: 12),
                onPressed: onIncrement,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildRoomsList() {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemCount: _rooms.length,
      itemBuilder: (context, index) {
        final room = _rooms[index];
        final isSelected = _selectedRooms[room.id] ?? false;
        final isExpanded = _expandedRooms[room.id] ?? false;
        final isCompared = _comparedRooms[room.id] ?? false;

        return Container(
          margin: const EdgeInsets.only(bottom: 16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: const [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 8,
                offset: Offset(0, 2),
              ),
            ],
            border: isSelected
                ? Border.all(color: const Color(0xFF2196F3), width: 2)
                : null,
          ),
          child: Column(
            children: [
              // Room Header
              _buildRoomHeader(room, isSelected, isCompared),

              // Room Images
              _buildRoomImages(room),

              // Room Details
              _buildRoomDetails(room, isExpanded),

              // Select Button
              _buildSelectButton(room, isSelected),
            ],
          ),
        );
      },
    );
  }

  Widget _buildRoomHeader(Room room, bool isSelected, bool isCompared) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  room.name,
                  style: GoogleFonts.poppins(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  room.description,
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
          Row(
            children: [
              // Compare Button
              IconButton(
                icon: Icon(
                  isCompared ? Icons.compare : Icons.compare_arrows,
                  color: isCompared ? const Color(0xFF2196F3) : Colors.grey,
                ),
                onPressed: () => _toggleRoomComparison(room.id),
              ),

              // Price
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '\$${room.price}',
                    style: GoogleFonts.poppins(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFF2196F3),
                    ),
                  ),
                  Text(
                    'per night',
                    style: GoogleFonts.poppins(
                      fontSize: 10,
                      color: Colors.grey[500],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildRoomImages(Room room) {
    return Container(
      height: 120,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: room.images.length,
        itemBuilder: (context, index) {
          return Container(
            width: 160,
            margin: const EdgeInsets.only(right: 8),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              image: DecorationImage(
                image: NetworkImage(room.images[index]),
                fit: BoxFit.cover,
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildRoomDetails(Room room, bool isExpanded) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Basic Info
          Row(
            children: [
              _buildInfoChip(Icons.hotel, room.bedType),
              const SizedBox(width: 8),
              _buildInfoChip(Icons.people, '${room.capacity} Guests'),
              const SizedBox(width: 8),
              _buildInfoChip(Icons.aspect_ratio, room.size),
            ],
          ),

          const SizedBox(height: 12),

          // Amenities
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: room.amenities
                .take(isExpanded ? room.amenities.length : 3)
                .map((amenity) {
              return Chip(
                label: Text(
                  amenity,
                  style: GoogleFonts.poppins(fontSize: 10),
                ),
                backgroundColor: Colors.grey[100],
              );
            }).toList(),
          ),

          if (room.amenities.length > 3)
            TextButton(
              onPressed: () => _toggleRoomExpansion(room.id),
              child: Text(
                isExpanded ? 'Show Less' : 'Show More Amenities',
                style: GoogleFonts.poppins(
                  fontSize: 12,
                  color: const Color(0xFF2196F3),
                ),
              ),
            ),

          // Availability
          Text(
            '${room.available} room${room.available > 1 ? 's' : ''} available',
            style: GoogleFonts.poppins(
              fontSize: 12,
              color: room.available > 0 ? Colors.green : Colors.red,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoChip(IconData icon, String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: Colors.grey[600]),
          const SizedBox(width: 4),
          Text(
            text,
            style: GoogleFonts.poppins(
              fontSize: 10,
              color: Colors.grey[700],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSelectButton(Room room, bool isSelected) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      child: ElevatedButton(
        onPressed:
            room.available > 0 ? () => _toggleRoomSelection(room.id) : null,
        style: ElevatedButton.styleFrom(
          backgroundColor:
              isSelected ? const Color(0xFF2196F3) : Colors.grey[200],
          foregroundColor: isSelected ? Colors.white : Colors.grey[600],
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: Text(
          isSelected ? 'Selected' : 'Select Room',
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  Widget _buildActionBar() {
    final selectedCount = _selectedRooms.values.where((value) => value).length;
    final totalPrice = _rooms
        .where((room) => _selectedRooms[room.id] ?? false)
        .fold(0, (sum, room) => sum + room.price * _totalNights);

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
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  '$selectedCount room${selectedCount != 1 ? 's' : ''} selected',
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (selectedCount > 0 && _totalNights > 0)
                  Text(
                    'Total: \$$totalPrice',
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFF2196F3),
                    ),
                  ),
              ],
            ),
          ),
          ElevatedButton(
            onPressed: _proceedToBooking,
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF2196F3),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
            ),
            child: Text(
              'Continue',
              style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showComparisonView() {
    final comparedRooms =
        _rooms.where((room) => _comparedRooms[room.id] ?? false).toList();

    if (comparedRooms.length < 2) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Select at least 2 rooms to compare'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => _buildComparisonSheet(comparedRooms),
    );
  }

  Widget _buildComparisonSheet(List<Room> comparedRooms) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.8,
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Text(
            'Room Comparison',
            style: GoogleFonts.poppins(
              fontSize: 20,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: ListView(
              children: [
                // Room Names
                Row(
                  children: comparedRooms.map((room) {
                    return Expanded(
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          border: Border(
                              bottom: BorderSide(color: Colors.grey[300]!)),
                        ),
                        child: Text(
                          room.name,
                          textAlign: TextAlign.center,
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),

                // Prices
                _buildComparisonRow('Price per night',
                    comparedRooms.map((r) => '\$${r.price}').toList()),

                // Size
                _buildComparisonRow(
                    'Room Size', comparedRooms.map((r) => r.size).toList()),

                // Capacity
                _buildComparisonRow('Capacity',
                    comparedRooms.map((r) => '${r.capacity} Guests').toList()),

                // Bed Type
                _buildComparisonRow(
                    'Bed Type', comparedRooms.map((r) => r.bedType).toList()),

                // Amenities
                _buildComparisonRow('Amenities',
                    comparedRooms.map((r) => r.amenities.join(', ')).toList()),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildComparisonRow(String label, List<String> values) {
    return Row(
      children: [
        Container(
          width: 100,
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            border: Border(bottom: BorderSide(color: Colors.grey[300]!)),
          ),
          child: Text(
            label,
            style: GoogleFonts.poppins(
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        ...values.map((value) {
          return Expanded(
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                border: Border(bottom: BorderSide(color: Colors.grey[300]!)),
              ),
              child: Text(
                value,
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(fontSize: 12),
              ),
            ),
          );
        }).toList(),
      ],
    );
  }
}

class Room {
  final String id;
  final String name;
  final String description;
  final int price;
  final List<String> images;
  final String bedType;
  final int capacity;
  final List<String> amenities;
  final String size;
  final int available;

  Room({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.images,
    required this.bedType,
    required this.capacity,
    required this.amenities,
    required this.size,
    required this.available,
  });
}
