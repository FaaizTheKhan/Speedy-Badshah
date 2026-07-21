import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../order_provider.dart';
import '../core/services/firebase_service.dart';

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
  double _baseFare = 5.0;
  double _weightSurcharge = 0.0;
  double _promoDiscount = 0.0;
  bool _isFindingRider = false;
  bool _riderFound = false;

  void _calculateFare() {
    setState(() {
      if (_packageType == 'documents') {
        _weightSurcharge = 0.0;
      } else if (_packageType == 'food') {
        _weightSurcharge = 1.0;
      } else if (_packageType == 'groceries') {
        _weightSurcharge = 2.0;
      } else if (_packageType == 'electronics') {
        _weightSurcharge = 3.0;
      } else if (_packageType == 'custom') {
        _weightSurcharge = 5.0;
      }
    });
  }

  void _applyPromo() {
    if (_promoController.text.toLowerCase() == 'badshah') {
      setState(() {
        _promoDiscount = (_baseFare + _weightSurcharge) * 0.2; // 20% off
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Promo code applied successfully!')),
      );
    } else {
      setState(() {
        _promoDiscount = 0.0;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Invalid promo code.')),
      );
    }
  }

  double get _totalFare => _baseFare + _weightSurcharge - _promoDiscount;

  void _findRider() {
    if (_pickupController.text.isEmpty || _deliveryController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill in pickup and delivery locations.')),
      );
      return;
    }

    setState(() {
      _isFindingRider = true;
    });

    // Create the order immediately
    final order = OrderModel(
      id: 'JOB-${DateTime.now().millisecondsSinceEpoch % 1000}',
      status: 'pending',
      customerName: 'Salman Shah', // Hardcoded for dummy example
      pickupLocation: _pickupController.text,
      deliveryLocation: _deliveryController.text,
      packageType: _packageType,
      price: _totalFare,
    );

    ref.read(liveOrdersProvider.notifier).addOrder(order);

    // Simulate scanning for riders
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
        title: const Text('Book Delivery', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFFFFE500),
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Padding(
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
      ),
    );
  }

  Widget _buildBookingForm() {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Schedule a Delivery',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            _buildTextField('Pickup Address', _pickupController, 'Enter pickup location'),
            const SizedBox(height: 12),
            _buildTextField('Delivery Coordinates / Address', _deliveryController, 'Enter delivery location'),
            const SizedBox(height: 12),
            _buildPackageTypeDropdown(),
            const SizedBox(height: 12),
            _buildTextField('Special Instructions', _instructionsController, 'Any delivery notes...', maxLines: 2),
            const SizedBox(height: 16),
            _buildFareCalculator(),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: _findRider,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black,
                foregroundColor: const Color(0xFFFFE500),
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
              child: const Text('Find Rider', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(String label, TextEditingController controller, String hint, {int maxLines = 1}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 14)),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          maxLines: maxLines,
          decoration: InputDecoration(
            hintText: hint,
            filled: true,
            fillColor: Colors.grey[50],
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide(color: Colors.grey[300]!)),
            enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide(color: Colors.grey[300]!)),
            focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: Color(0xFFFFE500))),
          ),
        ),
      ],
    );
  }

  Widget _buildPackageTypeDropdown() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Package Type', style: TextStyle(fontWeight: FontWeight.w500, fontSize: 14)),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            color: Colors.grey[50],
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.grey[300]!),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              isExpanded: true,
              value: _packageType,
              onChanged: (String? newValue) {
                if (newValue != null) {
                  setState(() {
                    _packageType = newValue;
                    _calculateFare();
                  });
                }
              },
              items: const [
                DropdownMenuItem(value: 'documents', child: Text('Documents (up to 1kg)')),
                DropdownMenuItem(value: 'food', child: Text('Food')),
                DropdownMenuItem(value: 'groceries', child: Text('Groceries')),
                DropdownMenuItem(value: 'electronics', child: Text('Electronics')),
                DropdownMenuItem(value: 'custom', child: Text('Custom / Bulky (1kg+)')),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildFareCalculator() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey[200]!),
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
                    hintText: 'Promo Code',
                    isDense: true,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(6)),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              ElevatedButton(
                onPressed: _applyPromo,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.grey[200],
                  foregroundColor: Colors.black87,
                  elevation: 0,
                ),
                child: const Text('Apply'),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _buildFareRow('Base Fare:', '\$${_baseFare.toStringAsFixed(2)}'),
          const SizedBox(height: 4),
          _buildFareRow('Weight Surcharge:', '\$${_weightSurcharge.toStringAsFixed(2)}'),
          if (_promoDiscount > 0) ...[
            const SizedBox(height: 4),
            _buildFareRow('Promo Discount:', '-\$${_promoDiscount.toStringAsFixed(2)}', color: Colors.green),
          ],
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 8),
            child: Divider(),
          ),
          _buildFareRow('Total:', '\$${_totalFare.toStringAsFixed(2)}', isBold: true),
        ],
      ),
    );
  }

  Widget _buildFareRow(String label, String value, {Color? color, bool isBold = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
            fontSize: isBold ? 18 : 14,
            color: color,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
            fontSize: isBold ? 18 : 14,
            color: color,
          ),
        ),
      ],
    );
  }

  Widget _buildScanningState() {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 48.0, horizontal: 16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircularProgressIndicator(color: Color(0xFFFFE500)),
            const SizedBox(height: 24),
            const Text(
              'Scanning for nearby active couriers...',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              'Connecting to Speedy Badshah Network...',
              style: TextStyle(fontSize: 12, color: Colors.grey[600], fontFamily: 'monospace'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMatchedState() {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.green, width: 3),
                image: const DecorationImage(
                  image: AssetImage('assets/logo.jpg'),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Captain Zahid Khan',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text(
              'Vehicle: BADSHAH-99',
              style: TextStyle(fontSize: 14, color: Colors.grey[600]),
            ),
            const SizedBox(height: 12),
            const Text(
              'Arriving in 5 mins',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.green),
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: () {
                // Simulate whatsapp launch
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Launching WhatsApp...')),
                );
              },
              icon: const Icon(Icons.chat),
              label: const Text('Contact via WhatsApp'),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF25D366),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 24),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
            ),
            const SizedBox(height: 12),
            TextButton(
              onPressed: () {
                setState(() {
                  _riderFound = false;
                  _pickupController.clear();
                  _deliveryController.clear();
                  _instructionsController.clear();
                  _promoController.clear();
                });
              },
              child: const Text('Book Another Delivery'),
            ),
          ],
        ),
      ),
    );
  }
}
