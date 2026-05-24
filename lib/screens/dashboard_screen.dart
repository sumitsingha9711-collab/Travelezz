import 'package:flutter/material.dart';
import 'dart:async';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final TextEditingController _touristHashController = TextEditingController();
  bool _loading = false;
  Map<String, dynamic>? _verificationResult;

  // Mock alert data (same shape as your TSX)
  final List<Map<String, dynamic>> _mockAlerts = [
    {
      'id': 1,
      'type': 'emergency',
      'location': 'Central Park',
      'time': '10 min ago',
      'tourists': 1
    },
    {
      'id': 2,
      'type': 'geofence',
      'location': 'Restricted Zone A',
      'time': '25 min ago',
      'tourists': 3
    },
    {
      'id': 3,
      'type': 'emergency',
      'location': 'Brooklyn Bridge',
      'time': '1 hour ago',
      'tourists': 1
    },
  ];

  final List<Map<String, dynamic>> _mockClusters = [
    {'id': 1, 'location': 'Times Square', 'count': 45, 'status': 'safe'},
    {'id': 2, 'location': 'Central Park', 'count': 32, 'status': 'warning'},
    {'id': 3, 'location': 'Statue of Liberty', 'count': 28, 'status': 'safe'},
    {'id': 4, 'location': 'Brooklyn Bridge', 'count': 15, 'status': 'alert'},
  ];

  Future<void> _handleVerifyTourist() async {
    final hash = _touristHashController.text.trim();
    if (hash.isEmpty) return;

    setState(() {
      _loading = true;
      _verificationResult = null;
    });

    try {
      // simulate API delay
      await Future.delayed(const Duration(milliseconds: 1400));

      if (!mounted) return;

      final bool isValid = hash.contains('TST-') || hash.length > 5;
      final lastSeen = TimeOfDay.fromDateTime(DateTime.now()).format(context);

      final result = {
        'isValid': isValid,
        'tourist': isValid
            ? {
                'name': 'John Doe',
                'id': hash,
                'status': 'Active',
                'expiryDate': '2024-12-31',
                'location': 'Times Square, NYC',
                'lastSeen': lastSeen,
              }
            : null,
      };

      setState(() => _verificationResult = result);

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(isValid ? 'Tourist Verified' : 'Verification Failed'),
          backgroundColor: isValid ? Colors.green : Colors.red,
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Verification Error. Please try again.'),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Color _clusterColor(String status) {
    switch (status) {
      case 'safe':
        return Colors.green;
      case 'warning':
        return Colors.orange;
      case 'alert':
        return Colors.red;
      default:
        return Colors.blueGrey;
    }
  }

  @override
  void dispose() {
    _touristHashController.dispose();
    super.dispose();
  }

  Widget _buildStatCard(IconData icon, String value, String label,
      {Color? iconColor}) {
    final theme = Theme.of(context);
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 12),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 28, color: iconColor ?? theme.colorScheme.primary),
            const SizedBox(height: 8),
            Text(value,
                style:
                    const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 6),
            Text(label, style: theme.textTheme.bodySmall),
          ],
        ),
      ),
    );
  }

  Widget _buildVerificationCard() {
    final theme = Theme.of(context);
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Row(
              children: [
                Icon(Icons.qr_code, color: theme.colorScheme.primary),
                const SizedBox(width: 8),
                Text('Tourist Verification',
                    style: theme.textTheme.titleMedium),
              ],
            ),
            const SizedBox(height: 8),
            Text('Enter or scan tourist hash to verify identity',
                style: theme.textTheme.bodySmall),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: _touristHashController,
                    decoration: const InputDecoration(
                      hintText: 'Enter tourist hash (e.g., TST-1234567890)',
                      isDense: true,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                SizedBox(
                  height: 40,
                  child: ElevatedButton(
                    onPressed:
                        (_loading || _touristHashController.text.trim().isEmpty)
                            ? null
                            : _handleVerifyTourist,
                    child: _loading
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(
                                strokeWidth: 2, color: Colors.white),
                          )
                        : const Icon(Icons.search, size: 18),
                  ),
                )
              ],
            ),
            const SizedBox(height: 12),
            if (_verificationResult != null) ...[
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: _verificationResult!['isValid']
                      ? Colors.green[50]
                      : Colors.red[50],
                  border: Border.all(
                      color: _verificationResult!['isValid']
                          ? Colors.green.shade200
                          : Colors.red.shade200),
                  borderRadius: BorderRadius.circular(8),
                ),
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          _verificationResult!['isValid']
                              ? Icons.check_circle
                              : Icons.cancel,
                          color: _verificationResult!['isValid']
                              ? Colors.green
                              : Colors.red,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          _verificationResult!['isValid']
                              ? 'Tourist Verified'
                              : 'Verification Failed',
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    if (_verificationResult!['isValid'] &&
                        _verificationResult!['tourist'] != null)
                      Column(
                        children: [
                          _infoRow(
                              'Name', _verificationResult!['tourist']['name']),
                          _infoRow('Status',
                              _verificationResult!['tourist']['status'],
                              valueColor: Colors.green),
                          _infoRow('Expires',
                              _verificationResult!['tourist']['expiryDate']),
                          _infoRow('Last Location',
                              _verificationResult!['tourist']['location']),
                        ],
                      ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _infoRow(String title, String? value, {Color? valueColor}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Expanded(
              child:
                  Text(title, style: const TextStyle(color: Colors.black54))),
          Text(value ?? '-',
              style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: valueColor ?? Colors.black)),
        ],
      ),
    );
  }

  Widget _buildAlertCard(Map<String, dynamic> alert) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Row(
          children: [
            const Icon(Icons.warning, color: Colors.red),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(alert['location'],
                      style: const TextStyle(fontWeight: FontWeight.w600)),
                  const SizedBox(height: 4),
                  Text('${alert['tourists']} tourist(s) • ${alert['time']}',
                      style:
                          const TextStyle(fontSize: 12, color: Colors.black54)),
                ],
              ),
            ),
            TextButton(
              onPressed: () {
                // View action placeholder
                ScaffoldMessenger.of(context)
                    .showSnackBar(const SnackBar(content: Text('View alert')));
              },
              child: const Text('View'),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildClustersMapArea(double height) {
    // Simulate cluster map with positioned circles and small labels
    return Container(
      height: height,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
            colors: [Color(0xFFEEF7FF), Color(0xFFEFFEED)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Stack(
        children: [
          // Light grid - subtle
          Positioned.fill(
            child: Opacity(
              opacity: 0.08,
              child: Image.asset(
                'assets/grid.png',
                fit: BoxFit.cover,
                // if you don't have grid asset, this line won't break the app; it's optional
              ),
            ),
          ),

          // Cluster marker examples (hardcoded positions)
          Positioned(
            left: 40,
            top: 30,
            child: _clusterBubble(45, _clusterColor('safe')),
          ),
          Positioned(
            right: 60,
            top: 70,
            child:
                _clusterBubble(32, _clusterColor('warning'), bg: Colors.orange),
          ),
          Positioned(
            left: 80,
            bottom: 50,
            child: _clusterBubble(28, _clusterColor('safe'),
                bg: Theme.of(context).colorScheme.primary),
          ),
          Positioned(
            right: 40,
            bottom: 40,
            child: _clusterBubble(15, _clusterColor('alert'), bg: Colors.red),
          ),
        ],
      ),
    );
  }

  Widget _clusterBubble(int count, Color outlineColor, {Color? bg}) {
    final Color background = bg ?? outlineColor;
    return Column(
      children: [
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: background,
            shape: BoxShape.circle,
            border: Border.all(color: Colors.white, width: 2),
            boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 4)],
          ),
          alignment: Alignment.center,
          child: Text('$count',
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.bold)),
        ),
        SizedBox(
          width: 0,
          height: 0,
        )
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    // Responsive layout: for large widths show two-column layout for the verification & alerts section
    final width = MediaQuery.of(context).size.width;
    final bool twoColumn = width >= 900;

    return Scaffold(
      appBar: AppBar(
        title: const Text(' Dashboard'),
        centerTitle: true,
        elevation: 1,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 14),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1200),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Header
                  Column(
                    children: [
                      const SizedBox(height: 6),
                      CircleAvatar(
                        radius: 28,
                        backgroundColor: Theme.of(context)
                            .colorScheme
                            .primary
                            .withOpacity(0.12),
                        child: Icon(Icons.people,
                            size: 28,
                            color: Theme.of(context).colorScheme.primary),
                      ),
                      const SizedBox(height: 12),
                      const Text(' Dashboard',
                          style: TextStyle(
                              fontSize: 26, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 6),
                      Text(' tourist safety status',
                          style: Theme.of(context).textTheme.bodyMedium),
                    ],
                  ),
                  const SizedBox(height: 18),

                  // Stats cards (3)
                  Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: [
                      SizedBox(
                          width: 260,
                          child: _buildStatCard(
                              Icons.people, '1,247', 'Active Tourists')),
                      SizedBox(
                          width: 260,
                          child: _buildStatCard(
                              Icons.warning, '3', 'Active Alerts',
                              iconColor: Colors.red)),
                      SizedBox(
                          width: 260,
                          child: _buildStatCard(
                              Icons.shield, '98.5%', 'Safety Rate',
                              iconColor: Colors.green)),
                    ],
                  ),

                  const SizedBox(height: 18),

                  // Two column area: Verification and Live Alerts
                  twoColumn
                      ? Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(flex: 2, child: _buildVerificationCard()),
                            const SizedBox(width: 12),
                            Expanded(
                              flex: 1,
                              child: Card(
                                elevation: 4,
                                child: Padding(
                                  padding: const EdgeInsets.all(12),
                                  child: Column(
                                    children: [
                                      Row(
                                        children: [
                                          Icon(Icons.warning,
                                              color: Colors.red),
                                          const SizedBox(width: 8),
                                          Text('Live Alerts',
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .titleMedium),
                                        ],
                                      ),
                                      const SizedBox(height: 8),
                                      const Text(
                                          'Recent emergency and geofence alerts',
                                          style: TextStyle(fontSize: 12)),
                                      const SizedBox(height: 8),
                                      ..._mockAlerts.map(_buildAlertCard),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        )
                      : Column(
                          children: [
                            _buildVerificationCard(),
                            const SizedBox(height: 12),
                            Card(
                              elevation: 4,
                              child: Padding(
                                padding: const EdgeInsets.all(12),
                                child: Column(
                                  children: [
                                    Row(
                                      children: [
                                        Icon(Icons.warning, color: Colors.red),
                                        const SizedBox(width: 8),
                                        Text('Live Alerts',
                                            style: Theme.of(context)
                                                .textTheme
                                                .titleMedium),
                                      ],
                                    ),
                                    const SizedBox(height: 8),
                                    const Text(
                                        'Recent emergency and geofence alerts',
                                        style: TextStyle(fontSize: 12)),
                                    const SizedBox(height: 8),
                                    ..._mockAlerts.map(_buildAlertCard),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),

                  const SizedBox(height: 18),

                  // Tourist Clusters Card (map simulation)
                  Card(
                    elevation: 4,
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Row(
                            children: [
                              Icon(Icons.location_pin,
                                  color: Theme.of(context).colorScheme.primary),
                              const SizedBox(width: 8),
                              Text('Tourist Clusters',
                                  style:
                                      Theme.of(context).textTheme.titleMedium),
                            ],
                          ),
                          const SizedBox(height: 6),
                          const Text(
                              'Real-time tourist distribution across monitored areas',
                              style: TextStyle(fontSize: 12)),
                          const SizedBox(height: 12),
                          _buildClustersMapArea(210),
                          const SizedBox(height: 12),

                          // Cluster Details grid
                          GridView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            gridDelegate:
                                const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              childAspectRatio: 3.5,
                              mainAxisSpacing: 8,
                              crossAxisSpacing: 8,
                            ),
                            itemCount: _mockClusters.length,
                            itemBuilder: (context, i) {
                              final c = _mockClusters[i];
                              final clr = _clusterColor(c['status']);
                              return Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 8),
                                decoration: BoxDecoration(
                                  color: Colors.grey[100],
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Row(
                                  children: [
                                    Container(
                                        width: 10,
                                        height: 10,
                                        decoration: BoxDecoration(
                                            color: clr,
                                            shape: BoxShape.circle)),
                                    const SizedBox(width: 10),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Text(c['location'],
                                              style: const TextStyle(
                                                  fontWeight: FontWeight.w600)),
                                          Text('${c['count']} tourists',
                                              style: const TextStyle(
                                                  fontSize: 12,
                                                  color: Colors.black54)),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
