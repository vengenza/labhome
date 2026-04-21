import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:labhome/app_brand.dart';
import 'package:labhome/app_language.dart';
import 'package:labhome/order_models.dart';

class OrderDetailsScreen extends StatelessWidget {
  const OrderDetailsScreen({super.key, required this.order});

  final DeliveryOrder order;

  @override
  Widget build(BuildContext context) {
    final language = appLanguageFromContext(context);
    const cardShadow = BoxShadow(
      color: Colors.black12,
      blurRadius: 10,
      offset: Offset(0, 4),
    );

    return Scaffold(
      backgroundColor: HomeLabColors.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: const BackButton(color: Colors.black),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              AppText.orderDetails(language),
              style: TextStyle(
                color: Colors.black,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              order.id,
              style: const TextStyle(color: Colors.grey, fontSize: 12),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.more_vert, color: Colors.black),
            onPressed: () {},
          ),
        ],
      ),
      bottomNavigationBar: _buildBottomNav(context),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. Status Card
            _buildCard(
              boxShadow: const [cardShadow],
              child: Row(
                children: [
                  Icon(order.status.icon, color: order.status.color, size: 28),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        RichText(
                          text: TextSpan(
                            style: TextStyle(color: Colors.black, fontSize: 15),
                            children: [
                              TextSpan(text: '${AppText.orderStatus(language)}: '),
                              TextSpan(
                                text: order.status.labelFor(language),
                                style: TextStyle(
                                  color: order.status.color,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Text(
                          order.statusTimestamp,
                          style: const TextStyle(color: Colors.grey, fontSize: 13),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // 2. Patient Card
            _buildCard(
              title: AppText.patientSection(language),
              boxShadow: const [cardShadow],
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 24,
                    backgroundColor: HomeLabColors.primaryLight,
                    child: Text(
                      order.patientInitial,
                      style: const TextStyle(
                        color: HomeLabColors.primaryDark,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          order.patientName,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        Text(
                          order.patientPhone,
                          style: const TextStyle(color: Colors.grey),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.grey.shade100,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: IconButton(
                      icon: const Icon(Icons.phone, color: Colors.grey),
                      onPressed: () => _copyPhoneNumber(context),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // 3. Location Details Card
            _buildCard(
              boxShadow: const [cardShadow],
              child: Column(
                children: [
                  _buildLocationRow(
                    icon: Icons.location_on_outlined,
                    label: AppText.labNameLabel(language),
                    value: order.labName,
                    subValue: order.labAddress,
                    iconColor: HomeLabColors.warning,
                  ),
                  const Divider(height: 32),
                  _buildLocationRow(
                    icon: Icons.home_outlined,
                    label: AppText.deliveryAddress(language),
                    value: order.deliveryAddress,
                    iconColor: HomeLabColors.primary,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // 4. Quick Phone Card
            _buildCard(
              boxShadow: const [cardShadow],
              child: InkWell(
                borderRadius: BorderRadius.circular(12),
                onTap: () => _copyPhoneNumber(context),
                child: Row(
                  children: [
                    const Icon(Icons.phone_outlined, color: Colors.black54),
                    const SizedBox(width: 16),
                    Text(
                      order.patientPhone,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const Spacer(),
                    const Icon(Icons.copy_rounded, size: 18, color: Colors.grey),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // 5. Notes Section
            Text(
              AppText.additionalNotes(language),
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 14,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 8),
            _buildCard(
              boxShadow: const [cardShadow],
              child: Row(
                children: [
                  const Icon(
                    Icons.chat_bubble_outline,
                    color: Colors.grey,
                    size: 20,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      order.note,
                      style: const TextStyle(color: Colors.black87),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),

            // 6. Action Button
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: order.status == OrderStatus.pending
                    ? () => Navigator.of(context).pop(true)
                    : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: HomeLabColors.primary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(28),
                  ),
                  elevation: 0,
                ),
                child: Text(
                  order.status == OrderStatus.pending
                      ? AppText.acceptRequest(language)
                      : AppText.orderAlreadyAccepted(language),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  void _copyPhoneNumber(BuildContext context) {
    final language = appLanguageFromContext(context);
    Clipboard.setData(ClipboardData(text: order.patientPhone));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(AppText.copiedNumber(language, order.patientPhone))),
    );
  }

  // --- Helper Widgets ---

  Widget _buildCard({
    String? title,
    required Widget child,
    List<BoxShadow>? boxShadow,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (title != null) ...[
          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 15,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 8),
        ],
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: boxShadow,
          ),
          child: child,
        ),
      ],
    );
  }

  Widget _buildLocationRow({
    required IconData icon,
    required String label,
    required String value,
    String? subValue,
    required Color iconColor,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: iconColor, size: 24),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(color: Colors.grey, fontSize: 12),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
              if (subValue != null)
                Text(
                  subValue,
                  style: const TextStyle(color: Colors.black54, fontSize: 13),
                ),
            ],
          ),
        ),
        Icon(Icons.near_me_outlined, color: iconColor, size: 20),
      ],
    );
  }

  Widget _buildBottomNav(BuildContext context) {
    final language = appLanguageFromContext(context);

    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      selectedItemColor: HomeLabColors.primary,
      unselectedItemColor: Colors.grey,
      showUnselectedLabels: true,
      currentIndex: 0,
      items: [
        BottomNavigationBarItem(
          icon: const Icon(Icons.home),
          label: AppText.home(language),
        ),
        const BottomNavigationBarItem(icon: Icon(Icons.search), label: ''),
        const BottomNavigationBarItem(icon: Icon(Icons.sync), label: ''),
        BottomNavigationBarItem(
          icon: const Icon(Icons.person_outline),
          label: AppText.profileNav(language),
        ),
      ],
    );
  }
}
