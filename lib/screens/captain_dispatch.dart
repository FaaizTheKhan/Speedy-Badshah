import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../order_provider.dart';
import '../features/dispatch/widgets/captain_radar_scanner.dart';
import '../core/models/order_model.dart';

class CaptainDispatchScreen extends ConsumerStatefulWidget {
  const CaptainDispatchScreen({super.key});

  @override
  ConsumerState<CaptainDispatchScreen> createState() => _CaptainDispatchScreenState();
}

class _CaptainDispatchScreenState extends ConsumerState<CaptainDispatchScreen> {
  bool _isOnline = true;

  @override
  Widget build(BuildContext context) {
    final jobs = ref.watch(liveOrdersProvider).where((job) => job.status == 'pending').toList();

    return Scaffold(
      backgroundColor: const Color(0xFF121212), // Dark theme for captain
      appBar: AppBar(
        title: Row(
          children: [
            const Icon(Icons.radar, color: Color(0xFFFFE500)),
            const SizedBox(width: 8),
            const Text('Dispatch Radar', style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 0.5)),
          ],
        ),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        elevation: 4,
        shadowColor: Colors.black.withOpacity(0.5),
        actions: [
          Container(
            margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: _isOnline ? Colors.green.withOpacity(0.1) : Colors.white10,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: _isOnline ? Colors.green : Colors.grey[700]!),
            ),
            child: Row(
              children: [
                Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: _isOnline ? Colors.greenAccent : Colors.grey,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 6),
                Text(
                  _isOnline ? 'ONLINE' : 'OFFLINE',
                  style: TextStyle(
                    color: _isOnline ? Colors.greenAccent : Colors.grey,
                    fontWeight: FontWeight.w900,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(width: 4),
                Switch(
                  value: _isOnline,
                  activeColor: Colors.greenAccent,
                  activeTrackColor: Colors.transparent,
                  inactiveThumbColor: Colors.grey,
                  inactiveTrackColor: Colors.transparent,
                  materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  onChanged: (val) {
                    setState(() {
                      _isOnline = val;
                    });
                  },
                ),
              ],
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // Map Placeholder Header for Captain
          Container(
            height: 150,
            decoration: const BoxDecoration(
              color: Color(0xFF1E1E1E),
              image: DecorationImage(
                image: AssetImage('assets/background.png'),
                fit: BoxFit.cover,
                opacity: 0.15,
                colorFilter: ColorFilter.mode(Colors.black54, BlendMode.darken),
              ),
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  width: double.infinity,
                  height: double.infinity,
                  color: _isOnline ? Colors.transparent : Colors.black87,
                ),
                if (!_isOnline)
                  const Text(
                    'GO ONLINE TO RECEIVE JOBS',
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, letterSpacing: 1.5),
                  )
                else
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFE500).withOpacity(0.9),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: const [
                        Icon(Icons.wifi_tethering, color: Colors.black, size: 20),
                        SizedBox(width: 8),
                        Text('Broadcasting Location...', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),
              ],
            ),
          ),

          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Available Jobs',
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: Colors.white),
                        ),
                        if (_isOnline)
                          Text(
                            '\${jobs.length} nearby',
                            style: TextStyle(color: Colors.grey[400], fontWeight: FontWeight.w600),
                          ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    if (jobs.isEmpty || !_isOnline)
                      _buildEmptyState()
                    else
                      ...jobs.map((job) => _buildJobCard(job)),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    if (!_isOnline) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 60.0),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white10,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.power_settings_new_rounded,
                  size: 64,
                  color: Colors.grey[600]
                ),
              ),
              const SizedBox(height: 24),
              const Text(
                'System Offline',
                style: TextStyle(fontSize: 20, color: Colors.white, fontWeight: FontWeight.w900),
              ),
              const SizedBox(height: 8),
              Text(
                'Toggle your status to start receiving orders.',
                style: TextStyle(fontSize: 14, color: Colors.grey[500]),
              ),
            ],
          ),
        ),
      );
    }

    return const Padding(
      padding: EdgeInsets.symmetric(vertical: 40.0),
      child: CaptainRadarScanner(),
    );
  }

  Widget _buildJobCard(OrderModel job) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white10),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.5), blurRadius: 10, offset: const Offset(0, 4)),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.white10,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    job.id,
                    style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 12, color: Colors.white70, letterSpacing: 1),
                  ),
                ),
                Text(
                  'Rs. \${job.price.toStringAsFixed(0)}',
                  style: const TextStyle(
                    color: Color(0xFFFFE500),
                    fontWeight: FontWeight.w900,
                    fontSize: 22,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            _buildRouteNode(Icons.my_location_rounded, 'PICKUP', job.pickupLocation, isFirst: true),
            _buildRouteNode(Icons.flag_rounded, 'DROPOFF', job.deliveryLocation, isLast: true),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
              decoration: BoxDecoration(
                color: Colors.black45,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  const Icon(Icons.inventory_2_outlined, color: Colors.grey, size: 16),
                  const SizedBox(width: 8),
                  Text(
                    job.packageType.toUpperCase(),
                    style: TextStyle(color: Colors.grey[400], fontWeight: FontWeight.w600, fontSize: 12),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                ref.read(liveOrdersProvider.notifier).acceptOrder(job.id);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Job \${job.id} Accepted! Route starting...', style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
                    backgroundColor: const Color(0xFFFFE500),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFFFE500),
                foregroundColor: Colors.black,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Text('ACCEPT ORDER', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 16, letterSpacing: 1.2)),
                  SizedBox(width: 8),
                  Icon(Icons.arrow_forward_rounded),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRouteNode(IconData icon, String type, String address, {bool isFirst = false, bool isLast = false}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            Icon(icon, color: isFirst ? const Color(0xFFFFE500) : Colors.white, size: 20),
            if (!isLast)
              Container(
                width: 2,
                height: 30,
                color: Colors.white24,
                margin: const EdgeInsets.symmetric(vertical: 4),
              ),
          ],
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                type,
                style: TextStyle(fontSize: 10, fontWeight: FontWeight.w900, color: Colors.grey[500], letterSpacing: 1),
              ),
              const SizedBox(height: 2),
              Text(
                address,
                style: const TextStyle(fontSize: 15, color: Colors.white, fontWeight: FontWeight.w600),
              ),
              if (!isLast) const SizedBox(height: 16),
            ],
          ),
        ),
      ],
    );
  }
}
