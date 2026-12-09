import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'admin/widgets/stat_card.dart';
import 'customer/theme/app_theme.dart';
import 'customer/widgets/service_card.dart';
import 'customer/widgets/status_badge.dart';
import 'provider/widgets/request_card.dart';

void main() => runApp(const SanadShowcase());

class SanadShowcase extends StatelessWidget {
  const SanadShowcase({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(390, 844),
      minTextAdapt: true,
      enableScaleWH: () => false,
      enableScaleText: () => false,
      builder: (context, _) => MaterialApp(
        title: 'Sanad Showcase',
        theme: AppTheme.lightTheme,
        debugShowCheckedModeBanner: false,
        home: const _BookingDemo(),
      ),
    );
  }
}

class _BookingDemo extends StatefulWidget {
  const _BookingDemo();

  @override
  State<_BookingDemo> createState() => _BookingDemoState();
}

class _BookingDemoState extends State<_BookingDemo> {
  final sampleServices = const {
    'Home cleaning': 120.0,
    'Plumbing visit': 95.0,
  };

  int currentTab = 0;
  ServiceRequest? request;
  OrderStatus? status;

  Future<void> _book(String name, double price) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(name),
        content: const Text('Create a booking using sample data.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Back'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Confirm booking'),
          ),
        ],
      ),
    );
    if (!mounted || confirmed != true) return;

    final now = DateTime.now();
    setState(() {
      request = ServiceRequest(
        id: 'DEMO-001',
        serviceTypeId: 'demo-service',
        serviceTypeName: name,
        serviceTypeColor: Theme.of(context).colorScheme.primary,
        location: 'Sample district',
        distanceKm: 2.5,
        scheduledAt: now.add(const Duration(days: 1)),
        expectedCost: price,
        expiresAt: now.add(const Duration(minutes: 10)),
      );
      status = OrderStatus.waitingAcceptance;
    });
  }

  void _setStatus(OrderStatus value) => setState(() => status = value);

  Widget _customerView() => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      if (status != null)
        ListTile(
          key: const Key('booking-status'),
          contentPadding: EdgeInsets.zero,
          title: Text(request!.serviceTypeName),
          subtitle: const Text('Demo booking'),
          trailing: StatusBadge(status: status!),
        ),
      Wrap(
        spacing: 16,
        runSpacing: 16,
        children: sampleServices.entries.map((entry) => SizedBox(
          width: 210,
          child: ServiceCard(
            name: entry.key,
            price: entry.value,
            rating: 4.6,
            reviewCount: 8,
            onTap: () => _book(entry.key, entry.value),
          ),
        )).toList(),
      ),
    ],
  );

  Widget _providerView() {
    if (status != OrderStatus.waitingAcceptance || request == null) {
      return const Text('No incoming requests. Try a booking from Customer.');
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RequestCard(
          key: ValueKey(request!.expiresAt),
          request: request!,
          onDetailsTap: () => showDialog<void>(
            context: context,
            builder: (context) => AlertDialog(
              title: Text(request!.serviceTypeName),
              content: const Text('Booking location and pricing use sample data.'),
            ),
          ),
        ),
        if (request!.expiresAt.isAfter(DateTime.now()))
          Wrap(
            spacing: 12,
            children: [
              FilledButton(
                onPressed: () => _setStatus(
                  request!.expiresAt.isAfter(DateTime.now())
                      ? OrderStatus.accepted
                      : OrderStatus.cancelled,
                ),
                child: const Text('Accept request'),
              ),
              OutlinedButton(
                onPressed: () => _setStatus(OrderStatus.cancelled),
                child: const Text('Decline'),
              ),
            ],
          ),
      ],
    );
  }

  Widget _adminView() => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      StatCard(
        icon: Icons.receipt_long_outlined,
        title: 'Demo bookings',
        value: request == null ? '0' : '1',
      ),
      if (status != null) ...[
        const SizedBox(height: 16),
        StatusBadge(status: status!),
      ],
      if (status == OrderStatus.accepted) ...[
        const SizedBox(height: 16),
        FilledButton(
          onPressed: () => _setStatus(OrderStatus.completed),
          child: const Text('Complete booking'),
        ),
      ],
    ],
  );

  @override
  Widget build(BuildContext context) {
    final page = switch (currentTab) {
      1 => _providerView(),
      2 => _adminView(),
      _ => _customerView(),
    };
    return Scaffold(
      appBar: AppBar(title: const Text('Sanad Showcase')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 640),
          child: ListView(padding: const EdgeInsets.all(20), children: [page]),
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: currentTab,
        onDestinationSelected: (index) => setState(() => currentTab = index),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.storefront), label: 'Customer'),
          NavigationDestination(icon: Icon(Icons.handyman_outlined), label: 'Provider'),
          NavigationDestination(icon: Icon(Icons.dashboard_outlined), label: 'Admin'),
        ],
      ),
    );
  }
}
