import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:labhome/app_brand.dart';
import 'package:labhome/app_language.dart';
import 'package:labhome/order_models.dart';
import 'package:labhome/order_details_screen.dart';

class MyOrdersScreen extends StatefulWidget {
  const MyOrdersScreen({super.key});

  @override
  State<MyOrdersScreen> createState() => _MyOrdersScreenState();
}

class _MyOrdersScreenState extends State<MyOrdersScreen> {
  int selectedTab = 0;
  DeliveryOrder order = sampleDeliveryOrder;

  @override
  Widget build(BuildContext context) {
    final language = appLanguageFromContext(context);
    final pendingCount = order.status == OrderStatus.pending ? 1 : 0;
    final acceptedCount = order.status == OrderStatus.accepted ? 1 : 0;

    return Scaffold(
      backgroundColor: HomeLabColors.background,
      bottomNavigationBar: _buildBottomNav(),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildHeader(language, acceptedCount),
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                children: [
                  _buildTabToggle(language, pendingCount, acceptedCount),
                  const SizedBox(height: 24),
                  _buildCurrentTabContent(language),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(AppLanguage language, int acceptedCount) {
    return Container(
      padding: const EdgeInsets.only(top: 60, left: 24, right: 24, bottom: 30),
      decoration: const BoxDecoration(
        color: HomeLabColors.primary,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(30),
          bottomRight: Radius.circular(30),
        ),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    AppText.greeting(language),
                    style: const TextStyle(color: Colors.white70, fontSize: 16),
                  ),
                  const Text(
                    'Karim Benzema',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  _buildHeaderIcon(Icons.notifications_none),
                  const SizedBox(width: 12),
                  _buildHeaderIcon(null, label: 'K'),
                ],
              ),
            ],
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildStatCard(
                acceptedCount.toString(),
                AppText.activeOrders(language),
                Icons.trending_up,
              ),
              _buildStatCard(
                acceptedCount.toString(),
                AppText.totalDeliveries(language),
                Icons.access_time,
              ),
              _buildStatCard('4.8', AppText.rating(language), Icons.star_outline),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildHeaderIcon(IconData? icon, {String? label}) {
    return Container(
      height: 40,
      width: 40,
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.15),
        shape: BoxShape.circle,
      ),
      child: Center(
        child: icon != null
            ? Icon(icon, color: Colors.white, size: 20)
            : Text(
                label!,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
      ),
    );
  }

  Widget _buildStatCard(String value, String label, IconData icon) {
    return Container(
      width: MediaQuery.of(context).size.width * 0.28,
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Icon(icon, color: Colors.white, size: 20),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 10,
              height: 1.2,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabToggle(
    AppLanguage language,
    int pendingCount,
    int acceptedCount,
  ) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          _toggleBtn(AppText.availableRequests(language, pendingCount), 0),
          _toggleBtn(AppText.myDeliveries(language, acceptedCount), 1),
        ],
      ),
    );
  }

  Widget _toggleBtn(String text, int index) {
    final isSelected = selectedTab == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => selectedTab = index),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: isSelected ? HomeLabColors.primaryLight : Colors.transparent,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Center(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: isSelected ? HomeLabColors.primaryDark : Colors.black54,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCurrentTabContent(AppLanguage language) {
    final shouldShowOrder = selectedTab == 0
        ? order.status == OrderStatus.pending
        : order.status == OrderStatus.accepted;

    if (!shouldShowOrder) {
      return _buildEmptyState(language);
    }

    return _buildOrderRequestCard(language, order);
  }

  Widget _buildOrderRequestCard(AppLanguage language, DeliveryOrder currentOrder) {
    final isPending = currentOrder.status == OrderStatus.pending;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 10,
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
                currentOrder.id,
                style: TextStyle(
                  color: Colors.grey,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: currentOrder.status.backgroundColor,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  currentOrder.status.labelFor(language),
                  style: TextStyle(
                    color: currentOrder.status.color,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            currentOrder.labName,
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          _buildDetailRow(
            Icons.science_outlined,
            '${AppText.labAddressPrefix(language)}: ${currentOrder.labAddress}',
          ),
          const SizedBox(height: 12),
          _buildDetailRow(
            Icons.home_outlined,
            '${AppText.deliveryAddressPrefix(language)}: ${currentOrder.deliveryAddress}',
          ),
          const SizedBox(height: 12),
          _buildDetailRow(
            Icons.phone_outlined,
            '${currentOrder.patientName} - ${currentOrder.patientPhone}',
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: () => _openOrderDetails(currentOrder),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: HomeLabColors.primary,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    elevation: 0,
                  ),
                  child: Text(
                    isPending
                        ? AppText.acceptRequest(language)
                        : AppText.viewDetails(language),
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: OutlinedButton(
                  onPressed: isPending ? _rejectOrder : _copyPhoneNumber,
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: Colors.grey),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  child: Text(
                    isPending
                        ? AppText.rejectRequest(language)
                        : AppText.copyNumber(language),
                    style: const TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState(AppLanguage language) {
    final title = selectedTab == 0
        ? AppText.noAvailableRequests(language)
        : AppText.noAcceptedDeliveries(language);
    final subtitle = selectedTab == 0
        ? AppText.newRequestsAppearHere(language)
        : AppText.acceptedOrdersAppearHere(language);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 36),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 10,
          ),
        ],
      ),
      child: Column(
        children: [
          Icon(
            selectedTab == 0
                ? Icons.inventory_2_outlined
                : Icons.local_shipping_outlined,
            color: HomeLabColors.primary,
            size: 36,
          ),
          const SizedBox(height: 16),
          Text(
            title,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            subtitle,
            textAlign: TextAlign.center,
            style: const TextStyle(color: Colors.grey, height: 1.4),
          ),
        ],
      ),
    );
  }

  Future<void> _openOrderDetails(DeliveryOrder currentOrder) async {
    final language = appLanguageFromContext(context);
    final accepted = await Navigator.of(context).push<bool>(
      MaterialPageRoute<bool>(
        builder: (_) => OrderDetailsScreen(order: currentOrder),
      ),
    );

    if (accepted == true && mounted) {
      setState(() {
        order = order.copyWith(status: OrderStatus.accepted);
        selectedTab = 1;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppText.orderAcceptedSuccess(language))),
      );
    }
  }

  Future<void> _rejectOrder() async {
    final language = appLanguageFromContext(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(AppText.rejectRequestTitle(language)),
          content: Text(AppText.rejectRequestMessage(language)),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: Text(AppText.cancel(language)),
            ),
            FilledButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              style: FilledButton.styleFrom(
                backgroundColor: HomeLabColors.danger,
              ),
              child: Text(AppText.rejectRequest(language)),
            ),
          ],
        );
      },
    );

    if (confirmed == true && mounted) {
      setState(() {
        order = order.copyWith(status: OrderStatus.refused);
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppText.requestRejected(language))),
      );
    }
  }

  void _copyPhoneNumber() {
    final language = appLanguageFromContext(context);
    Clipboard.setData(ClipboardData(text: order.patientPhone));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(AppText.copiedNumber(language, order.patientPhone))),
    );
  }

  Widget _buildDetailRow(IconData icon, String text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 20, color: Colors.black87),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(
              fontSize: 13,
              color: Colors.black87,
              height: 1.4,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildBottomNav() {
    final language = appLanguageFromContext(context);

    return BottomNavigationBar(
      currentIndex: 1,
      type: BottomNavigationBarType.fixed,
      selectedItemColor: HomeLabColors.primary,
      unselectedItemColor: Colors.grey,
      selectedFontSize: 10,
      unselectedFontSize: 10,
      items: [
        BottomNavigationBarItem(
          icon: const Icon(Icons.home_outlined),
          label: AppText.home(language),
        ),
        BottomNavigationBarItem(
          icon: const Icon(Icons.inventory_2_outlined),
          label: AppText.orders(language),
        ),
        BottomNavigationBarItem(
          icon: const Icon(Icons.local_shipping_outlined),
          label: AppText.deliveries(language),
        ),
        BottomNavigationBarItem(
          icon: const Icon(Icons.person_outline),
          label: AppText.profileNav(language),
        ),
      ],
    );
  }
}
