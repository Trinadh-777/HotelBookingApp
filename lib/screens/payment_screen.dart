import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class PaymentScreen extends StatefulWidget {
  const PaymentScreen({Key? key}) : super(key: key);

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  final _formKey = GlobalKey<FormState>();
  final _cardNumberController = TextEditingController();
  final _expiryDateController = TextEditingController();
  final _cvvController = TextEditingController();
  final _cardHolderController = TextEditingController();
  final _addressController = TextEditingController();
  final _cityController = TextEditingController();
  final _stateController = TextEditingController();
  final _zipCodeController = TextEditingController();

  // Payment state
  PaymentMethod _selectedPaymentMethod = PaymentMethod.creditCard;
  bool _isProcessing = false;
  bool _saveCardInfo = false;
  String _cardType = 'Unknown';

  // Mock booking data
  final Map<String, dynamic> _bookingData = {
    'total': 649.55,
    'subtotal': 517.0,
    'taxes': 77.55,
    'serviceFee': 25.0,
    'resortFee': 30.0,
    'promoDiscount': 0.0,
    'hotel': {
      'name': 'Grand Plaza Hotel',
      'location': 'New York, USA',
    },
    'dates': {
      'checkIn': 'Dec 15, 2024',
      'checkOut': 'Dec 18, 2024',
    },
    'nights': 3,
    'guests': 4,
  };

  @override
  void initState() {
    super.initState();
    _cardNumberController.addListener(_detectCardType);
  }

  @override
  void dispose() {
    _cardNumberController.dispose();
    _expiryDateController.dispose();
    _cvvController.dispose();
    _cardHolderController.dispose();
    _addressController.dispose();
    _cityController.dispose();
    _stateController.dispose();
    _zipCodeController.dispose();
    super.dispose();
  }

  void _detectCardType() {
    final number = _cardNumberController.text.replaceAll(' ', '');
    String type = 'Unknown';

    if (number.startsWith('4')) {
      type = 'Visa';
    } else if (number.startsWith('5')) {
      type = 'MasterCard';
    } else if (number.startsWith('34') || number.startsWith('37')) {
      type = 'Amex';
    } else if (number.startsWith('6')) {
      type = 'Discover';
    }

    if (type != _cardType) {
      setState(() {
        _cardType = type;
      });
    }
  }

  String? _validateCardNumber(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter card number';
    }
    final cleaned = value.replaceAll(' ', '');
    if (cleaned.length < 13) {
      return 'Card number is too short';
    }
    if (!RegExp(r'^\d+$').hasMatch(cleaned)) {
      return 'Only numbers are allowed';
    }
    return null;
  }

  String? _validateExpiryDate(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter expiry date';
    }
    if (!RegExp(r'^\d{2}/\d{2}$').hasMatch(value)) {
      return 'Use MM/YY format';
    }
    final parts = value.split('/');
    final month = int.tryParse(parts[0]);
    final year = int.tryParse(parts[1]);

    if (month == null || year == null) {
      return 'Invalid date';
    }
    if (month < 1 || month > 12) {
      return 'Invalid month';
    }

    final now = DateTime.now();
    final currentYear = now.year % 100;
    final currentMonth = now.month;

    if (year < currentYear || (year == currentYear && month < currentMonth)) {
      return 'Card has expired';
    }

    return null;
  }

  String? _validateCVV(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter CVV';
    }
    if (!RegExp(r'^\d+$').hasMatch(value)) {
      return 'Only numbers are allowed';
    }
    if (_cardType == 'Amex' ? value.length != 4 : value.length != 3) {
      return _cardType == 'Amex'
          ? 'Amex requires 4 digits'
          : 'CVV must be 3 digits';
    }
    return null;
  }

  String? _validateRequired(String? value, String fieldName) {
    if (value == null || value.isEmpty) {
      return 'Please enter $fieldName';
    }
    return null;
  }

  void _formatCardNumber(String value) {
    final cleaned = value.replaceAll(' ', '');
    final formatted = StringBuffer();

    for (int i = 0; i < cleaned.length; i++) {
      if (i > 0 && i % 4 == 0) {
        formatted.write(' ');
      }
      formatted.write(cleaned[i]);
    }

    _cardNumberController.value = _cardNumberController.value.copyWith(
      text: formatted.toString(),
      selection: TextSelection.collapsed(offset: formatted.length),
    );
  }

  void _formatExpiryDate(String value) {
    final cleaned = value.replaceAll('/', '');
    if (cleaned.length >= 2) {
      final formatted =
          '${cleaned.substring(0, 2)}/${cleaned.length > 2 ? cleaned.substring(2) : ''}';
      _expiryDateController.value = _expiryDateController.value.copyWith(
        text: formatted,
        selection: TextSelection.collapsed(offset: formatted.length),
      );
    }
  }

  Future<void> _processPayment() async {
    if (_selectedPaymentMethod == PaymentMethod.creditCard) {
      if (!_formKey.currentState!.validate()) {
        return;
      }
    }

    setState(() {
      _isProcessing = true;
    });

    // Simulate payment processing
    await Future.delayed(const Duration(seconds: 3));

    setState(() {
      _isProcessing = false;
    });

    // Mock payment result (80% success rate for demo)
    final isSuccess = DateTime.now().millisecond % 5 != 0;

    if (isSuccess) {
      _showSuccessDialog();
    } else {
      _showErrorDialog();
    }
  }

  void _showSuccessDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: Row(
          children: [
            const Icon(Icons.check_circle, color: Colors.green, size: 24),
            const SizedBox(width: 8),
            Text('Payment Successful',
                style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Your payment has been processed successfully.',
                style: GoogleFonts.poppins()),
            const SizedBox(height: 8),
            Text('Amount: \$${_bookingData['total']}',
                style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            Text('Confirmation: #${DateTime.now().millisecondsSinceEpoch}',
                style: GoogleFonts.poppins(fontSize: 12)),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pushReplacementNamed(context, '/booking-confirmation');
            },
            child: const Text('View Booking'),
          ),
        ],
      ),
    );
  }

  void _showErrorDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Row(
          children: [
            const Icon(Icons.error_outline, color: Colors.red, size: 24),
            const SizedBox(width: 8),
            Text('Payment Failed',
                style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('We encountered an issue processing your payment.',
                style: GoogleFonts.poppins()),
            const SizedBox(height: 8),
            Text('Please check your card details and try again.',
                style: GoogleFonts.poppins(fontSize: 12)),
            const SizedBox(height: 8),
            Text('Error Code: ${DateTime.now().second}',
                style: GoogleFonts.poppins(fontSize: 10, color: Colors.grey)),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Try Again'),
          ),
        ],
      ),
    );
  }

  Widget _buildSecurityBadges() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _buildSecurityBadge(Icons.lock, 'SSL Secured'),
          const SizedBox(width: 16),
          _buildSecurityBadge(Icons.credit_card, 'PCI Compliant'),
          const SizedBox(width: 16),
          _buildSecurityBadge(Icons.security, '256-bit Encryption'),
        ],
      ),
    );
  }

  Widget _buildSecurityBadge(IconData icon, String text) {
    return Column(
      children: [
        Icon(icon, size: 20, color: Colors.green),
        const SizedBox(height: 4),
        Text(
          text,
          style: GoogleFonts.poppins(
            fontSize: 10,
            color: Colors.grey[600],
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Payment',
          style: GoogleFonts.poppins(
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black87),
          onPressed: _isProcessing ? null : () => Navigator.pop(context),
        ),
      ),
      body: _isProcessing ? _buildProcessingState() : _buildPaymentForm(),
      bottomNavigationBar: _isProcessing ? null : _buildConfirmButton(),
    );
  }

  Widget _buildProcessingState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            width: 80,
            height: 80,
            child: CircularProgressIndicator(
              strokeWidth: 6,
              valueColor:
                  const AlwaysStoppedAnimation<Color>(Color(0xFF2196F3)),
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'Processing Payment...',
            style: GoogleFonts.poppins(
              fontSize: 20,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Please do not close the app',
            style: GoogleFonts.poppins(
              fontSize: 14,
              color: Colors.grey[600],
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'This may take a few seconds',
            style: GoogleFonts.poppins(
              fontSize: 12,
              color: Colors.grey[500],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentForm() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Price Summary
          _buildPriceSummary(),
          const SizedBox(height: 24),

          // Security Badges
          _buildSecurityBadges(),
          const SizedBox(height: 24),

          // Payment Method Selection
          _buildPaymentMethodSection(),
          const SizedBox(height: 24),

          // Credit Card Form
          if (_selectedPaymentMethod == PaymentMethod.creditCard)
            _buildCreditCardForm(),

          // PayPal/Google Pay Placeholder
          if (_selectedPaymentMethod != PaymentMethod.creditCard)
            _buildAlternativePaymentMethod(),

          const SizedBox(height: 30),
        ],
      ),
    );
  }

  Widget _buildPriceSummary() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Booking Summary',
            style: GoogleFonts.poppins(
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 12),
          _buildSummaryRow('Hotel', _bookingData['hotel']['name']),
          _buildSummaryRow('Dates',
              '${_bookingData['dates']['checkIn']} - ${_bookingData['dates']['checkOut']}'),
          _buildSummaryRow('Guests',
              '${_bookingData['guests']} guests • ${_bookingData['nights']} nights'),
          const Divider(),
          _buildSummaryRow('Subtotal', '\$${_bookingData['subtotal']}'),
          _buildSummaryRow('Taxes & Fees', '\$${_bookingData['taxes']}'),
          if (_bookingData['promoDiscount'] > 0)
            _buildSummaryRow(
                'Promo Discount', '-\$${_bookingData['promoDiscount']}',
                isDiscount: true),
          const Divider(),
          _buildSummaryRow(
            'Total',
            '\$${_bookingData['total']}',
            isTotal: true,
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryRow(String label, String value,
      {bool isTotal = false, bool isDiscount = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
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

  Widget _buildPaymentMethodSection() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Payment Method',
            style: GoogleFonts.poppins(
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 12),
          _buildPaymentMethodOption(
            PaymentMethod.creditCard,
            'Credit/Debit Card',
            Icons.credit_card,
          ),
          _buildPaymentMethodOption(
            PaymentMethod.paypal,
            'PayPal',
            Icons.payment,
          ),
          _buildPaymentMethodOption(
            PaymentMethod.googlePay,
            'Google Pay',
            Icons.phone_android,
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentMethodOption(
      PaymentMethod method, String title, IconData icon) {
    final isSelected = _selectedPaymentMethod == method;

    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      color:
          isSelected ? const Color(0xFF2196F3).withOpacity(0.1) : Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
        side: BorderSide(
          color: isSelected ? const Color(0xFF2196F3) : Colors.grey[300]!,
          width: isSelected ? 2 : 1,
        ),
      ),
      child: ListTile(
        leading: Icon(icon,
            color: isSelected ? const Color(0xFF2196F3) : Colors.grey[600]),
        title: Text(title,
            style: GoogleFonts.poppins(fontWeight: FontWeight.w500)),
        trailing: isSelected
            ? const Icon(Icons.check_circle, color: Color(0xFF2196F3))
            : null,
        onTap: () => setState(() => _selectedPaymentMethod = method),
      ),
    );
  }

  Widget _buildCreditCardForm() {
    return Form(
      key: _formKey,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: const [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 8,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Card Details',
              style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 16),

            // Card Number
            TextFormField(
              controller: _cardNumberController,
              decoration: InputDecoration(
                labelText: 'Card Number',
                hintText: '1234 5678 9012 3456',
                prefixIcon: const Icon(Icons.credit_card),
                suffixIcon: _cardType != 'Unknown'
                    ? Text(_cardType,
                        style: GoogleFonts.poppins(
                            fontSize: 12, fontWeight: FontWeight.w500))
                    : null,
                border: const OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(8))),
              ),
              keyboardType: TextInputType.number,
              validator: _validateCardNumber,
              onChanged: _formatCardNumber,
            ),
            const SizedBox(height: 16),

            // Expiry Date and CVV
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: _expiryDateController,
                    decoration: const InputDecoration(
                      labelText: 'Expiry Date',
                      hintText: 'MM/YY',
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.all(Radius.circular(8))),
                    ),
                    keyboardType: TextInputType.number,
                    validator: _validateExpiryDate,
                    onChanged: _formatExpiryDate,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: TextFormField(
                    controller: _cvvController,
                    decoration: InputDecoration(
                      labelText: 'CVV',
                      hintText: _cardType == 'Amex' ? '1234' : '123',
                      border: const OutlineInputBorder(
                          borderRadius: BorderRadius.all(Radius.circular(8))),
                    ),
                    keyboardType: TextInputType.number,
                    obscureText: true,
                    validator: _validateCVV,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Card Holder Name
            TextFormField(
              controller: _cardHolderController,
              decoration: const InputDecoration(
                labelText: 'Card Holder Name',
                hintText: 'John Doe',
                prefixIcon: Icon(Icons.person),
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(8))),
              ),
              validator: (value) =>
                  _validateRequired(value, 'card holder name'),
            ),
            const SizedBox(height: 24),

            // Billing Address
            Text(
              'Billing Address',
              style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 16),

            TextFormField(
              controller: _addressController,
              decoration: const InputDecoration(
                labelText: 'Street Address',
                hintText: '123 Main Street',
                prefixIcon: Icon(Icons.home),
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(8))),
              ),
              validator: (value) => _validateRequired(value, 'address'),
            ),
            const SizedBox(height: 16),

            Row(
              children: [
                Expanded(
                  flex: 2,
                  child: TextFormField(
                    controller: _cityController,
                    decoration: const InputDecoration(
                      labelText: 'City',
                      hintText: 'New York',
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.all(Radius.circular(8))),
                    ),
                    validator: (value) => _validateRequired(value, 'city'),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: TextFormField(
                    controller: _stateController,
                    decoration: const InputDecoration(
                      labelText: 'State',
                      hintText: 'NY',
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.all(Radius.circular(8))),
                    ),
                    validator: (value) => _validateRequired(value, 'state'),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: TextFormField(
                    controller: _zipCodeController,
                    decoration: const InputDecoration(
                      labelText: 'ZIP',
                      hintText: '10001',
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.all(Radius.circular(8))),
                    ),
                    keyboardType: TextInputType.number,
                    validator: (value) => _validateRequired(value, 'ZIP code'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Save Card Info
            CheckboxListTile(
              title: Text('Save card for future payments',
                  style: GoogleFonts.poppins()),
              value: _saveCardInfo,
              onChanged: (value) => setState(() => _saveCardInfo = value!),
              controlAffinity: ListTileControlAffinity.leading,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAlternativePaymentMethod() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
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
          Text(
            _selectedPaymentMethod == PaymentMethod.paypal
                ? 'PayPal Payment'
                : 'Google Pay Payment',
            style: GoogleFonts.poppins(
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 16),
          Icon(
            _selectedPaymentMethod == PaymentMethod.paypal
                ? Icons.payment
                : Icons.phone_android,
            size: 64,
            color: const Color(0xFF2196F3),
          ),
          const SizedBox(height: 16),
          Text(
            _selectedPaymentMethod == PaymentMethod.paypal
                ? 'You will be redirected to PayPal to complete your payment securely.'
                : 'You will be redirected to Google Pay to complete your payment securely.',
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(
              color: Colors.grey[600],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildConfirmButton() {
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
        child: SizedBox(
          height: 50,
          child: ElevatedButton(
            onPressed: _processPayment,
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF2196F3),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: Text(
              'Confirm Payment - \$${_bookingData['total']}',
              style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

enum PaymentMethod {
  creditCard,
  paypal,
  googlePay,
}
