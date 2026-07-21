import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/models/order_model.dart';
import '../order_provider.dart';

class CustomerBookingScreen extends ConsumerStatefulWidget {
  const CustomerBookingScreen({super.key});

  @override
  ConsumerState<CustomerBookingScreen> createState() => _CustomerBookingScreenState();
}

class _CustomerBookingScreenState extends ConsumerState<CustomerBookingScreen> {
  final _pickupController = TextEditingController();
  final _deliveryController = TextEditingController();
  final _instructionsController = TextEditingController();
  final _promoController = TextEditingController();

  String _packageType = 'documents';
  double _baseFare = 100.0;
  double _weightSurcharge = 0.0;
  double _promoDiscount = 0.0;
  bool _isFindingRider = false;
  bool _riderFound = false;

  void _calculateFare() {
    setState(() {
      if (_packageType == 'documents') {
        _weightSurcharge = 0.0;
      } else if (_packageType == 'food') {
        _weightSurcharge = 50.0;
      } else if (_packageType == 'groceries') {
        _weightSurcharge = 100.0;
      } else if (_packageType == 'electronics') {
        _weightSurcharge = 150.0;
      } else if (_packageType == 'custom') {
        _weightSurcharge = 250.0;
      }
    });
  }

  void _applyPromo() {
    if (_promoController.text.toLowerCase() == 'speedy50') {
      setState(() {
        _promoDiscount = 50.0;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Promo code SPEEDY50 applied!', style: TextStyle(color: Colors.black)),
          backgroundColor: Color(0xFFFFE500),
          behavior: SnackBarBehavior.floating,
        ),
      );
    } else {
      setState(() {
        _promoDiscount = 0.0;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Invalid promo code.', style: TextStyle(color: Colors.white)),
          backgroundColor: Colors.redAccent,
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  double get _totalFare => _baseFare + _weightSurcharge - _promoDiscount;

  void _findRider() {
    if (_pickupController.text.isEmpty || _deliveryController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter pickup and delivery locations.'),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    setState(() {
      _isFindingRider = true;
    });

    final order = OrderModel(
      id: 'JOB-\${DateTime.now().millisecondsSinceEpoch % 1000}',
      status: 'pending',
      customerId: 'CUST-1',

      pickupLocation: _pickupController.text,
      deliveryLocation: _deliveryController.text,
      packageType: _packageType,
      price: _totalFare,
    );

    ref.read(liveOrdersProvider.notifier).addOrder(order);

    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        setState(() {
          _isFindingRider = false;
          _riderFound = true;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text('Book Delivery', style: TextStyle(fontWeight: FontWeight.w900)),
        backgroundColor: const Color(0xFFFFE500),
        foregroundColor: Colors.black,
        elevation: 0,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Map Placeholder Header
            Container(
              height: 200,
              decoration: const BoxDecoration(
                color: Color(0xFFE0E0E0),
                image: DecorationImage(
                  image: AssetImage('assets/background.png'),
                  fit: BoxFit.cover,
                  opacity: 0.3,
                ),
              ),
              child: Center(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.7),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: const [
                      Icon(Icons.location_on, color: Color(0xFFFFE500), size: 20),
                      SizedBox(width: 8),
                      Text('Live Map Integration Pending', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (!_riderFound && !_isFindingRider) _buildBookingForm(),
                  if (_isFindingRider) _buildScanningState(),
                  if (_riderFound) _buildMatchedState(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBookingForm() {
    return Card(
      elevation: 4,
      shadowColor: Colors.black12,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Route Details',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 16),
            _buildTextField('Pickup Address', _pickupController, 'Enter pickup location', Icons.my_location),
            const SizedBox(height: 16),
            _buildTextField('Dropoff Address', _deliveryController, 'Enter delivery location', Icons.flag),
            const SizedBox(height: 24),
            const Text(
              'Parcel Type',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 12),
            _buildPackageTypeDropdown(),
            const SizedBox(height: 16),
            _buildTextField('Instructions (Optional)', _instructionsController, 'Doorbell, fragile...', Icons.note_alt_outlined, maxLines: 2),
            const SizedBox(height: 24),
            _buildFareCalculator(),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: _findRider,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black,
                foregroundColor: const Color(0xFFFFE500),
                padding: const EdgeInsets.symmetric(vertical: 18),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                elevation: 2,
              ),
              child: const Text('FIND CAPTAIN', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 16, letterSpacing: 1.2)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(String label, TextEditingController controller, String hint, IconData icon, {int maxLines = 1}) {
    return TextField(
      controller: controller,
      maxLines: maxLines,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(color: Colors.grey[700], fontWeight: FontWeight.bold),
        hintText: hint,
        prefixIcon: Icon(icon, color: Colors.grey[600]),
        filled: true,
        fillColor: Colors.grey[50],
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: Colors.grey[200]!)),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: Colors.grey[200]!)),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: Colors.black, width: 2)),
      ),
    );
  }

  Widget _buildPackageTypeDropdown() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          isExpanded: true,
          value: _packageType,
          icon: const Icon(Icons.keyboard_arrow_down, color: Colors.black),
          style: const TextStyle(color: Colors.black, fontSize: 16, fontWeight: FontWeight.w500),
          onChanged: (String? newValue) {
            if (newValue != null) {
              setState(() {
                _packageType = newValue;
                _calculateFare();
              });
            }
          },
          items: const [
            DropdownMenuItem(value: 'documents', child: Text('📄 Documents (up to 1kg)')),
            DropdownMenuItem(value: 'food', child: Text('🍔 Food Delivery')),
            DropdownMenuItem(value: 'groceries', child: Text('🛍️ Groceries (1-5kg)')),
            DropdownMenuItem(value: 'electronics', child: Text('💻 Electronics')),
            DropdownMenuItem(value: 'custom', child: Text('📦 Heavy Box (10kg+)')),
          ],
        ),
      ),
    );
  }

  Widget _buildFareCalculator() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFFFE500), width: 2),
        boxShadow: [BoxShadow(color: const Color(0xFFFFE500).withOpacity(0.1), blurRadius: 10, spreadRadius: 2)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _promoController,
                  decoration: InputDecoration(
                    hintText: 'Enter SPEEDY50',
                    isDense: true,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              ElevatedButton(
                onPressed: _applyPromo,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  foregroundColor: const Color(0xFFFFE500),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  elevation: 0,
                ),
                child: const Text('Apply', style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ],
          ),
          const SizedBox(height: 20),
          _buildFareRow('Base Fare:', 'Rs. \${_baseFare.toStringAsFixed(0)}'),
          const SizedBox(height: 8),
          _buildFareRow('Weight Surcharge:', '+ Rs. \${_weightSurcharge.toStringAsFixed(0)}'),
          if (_promoDiscount > 0) ...[
            const SizedBox(height: 8),
            _buildFareRow('Promo Discount:', '- Rs. \${_promoDiscount.toStringAsFixed(0)}', color: Colors.green),
          ],
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 12),
            child: Divider(thickness: 1.5),
          ),
          _buildFareRow('Estimated Total', 'Rs. \${_totalFare.toStringAsFixed(0)}', isBold: true, size: 22),
        ],
      ),
    );
  }

  Widget _buildFareRow(String label, String value, {Color? color, bool isBold = false, double size = 15}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontWeight: isBold ? FontWeight.w900 : FontWeight.w500,
            fontSize: size * 0.9,
            color: color ?? (isBold ? Colors.black : Colors.grey[700]),
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontWeight: isBold ? FontWeight.w900 : FontWeight.w600,
            fontSize: size,
            color: color ?? Colors.black,
          ),
        ),
      ],
    );
  }

  Widget _buildScanningState() {
    return Card(
      elevation: 4,
      shadowColor: Colors.black12,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 60.0, horizontal: 20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircularProgressIndicator(color: Colors.black, strokeWidth: 4),
            const SizedBox(height: 32),
            const Text(
              'Scanning Radar...',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            Text(
              'Broadcasting job to nearby Badshah captains.',
              style: TextStyle(fontSize: 14, color: Colors.grey[600], fontWeight: FontWeight.w500),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMatchedState() {
    return Card(
      elevation: 4,
      shadowColor: Colors.green.withOpacity(0.2),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: Colors.green, width: 2)
      ),
      child: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.green, width: 4),
                boxShadow: [BoxShadow(color: Colors.green.withOpacity(0.3), blurRadius: 15, spreadRadius: 2)],
                image: const DecorationImage(
                  image: AssetImage('assets/logo.jpg'),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Captain Assigned!',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 8),
            const Text(
              'Zahid Khan (BADSHAH-99)',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.green[50],
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Text(
                'Arriving in 5 mins',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w900, color: Colors.green),
              ),
            ),
            const SizedBox(height: 32),
            ElevatedButton.icon(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Launching WhatsApp...')),
                );
              },
              icon: const Icon(Icons.chat_bubble),
              label: const Text('Message Captain', style: TextStyle(fontWeight: FontWeight.w900)),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF25D366),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                minimumSize: const Size(double.infinity, 50),
              ),
            ),
            const SizedBox(height: 16),
            TextButton(
              onPressed: () {
                setState(() {
                  _riderFound = false;
                  _pickupController.clear();
                  _deliveryController.clear();
                  _instructionsController.clear();
                  _promoController.clear();
                  _weightSurcharge = 0.0;
                });
              },
              style: TextButton.styleFrom(foregroundColor: Colors.black54),
              child: const Text('Book Another Parcel', style: TextStyle(fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }
}
