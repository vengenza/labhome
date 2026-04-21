import 'package:flutter/material.dart';

import 'package:labhome/app_brand.dart';
import 'package:labhome/app_language.dart';

enum OrderStatus { pending, accepted, refused }

class DeliveryOrder {
  const DeliveryOrder({
    required this.id,
    required this.labName,
    required this.labAddress,
    required this.deliveryAddress,
    required this.patientName,
    required this.patientPhone,
    required this.note,
    required this.statusTimestamp,
    required this.status,
  });

  final String id;
  final String labName;
  final String labAddress;
  final String deliveryAddress;
  final String patientName;
  final String patientPhone;
  final String note;
  final String statusTimestamp;
  final OrderStatus status;

  String get patientInitial {
    final trimmedName = patientName.trim();
    return trimmedName.isEmpty ? '?' : trimmedName[0].toUpperCase();
  }

  DeliveryOrder copyWith({OrderStatus? status}) {
    return DeliveryOrder(
      id: id,
      labName: labName,
      labAddress: labAddress,
      deliveryAddress: deliveryAddress,
      patientName: patientName,
      patientPhone: patientPhone,
      note: note,
      statusTimestamp: statusTimestamp,
      status: status ?? this.status,
    );
  }
}

extension OrderStatusPresentation on OrderStatus {
  String labelFor(AppLanguage language) {
    switch (this) {
      case OrderStatus.pending:
        return AppText.pendingStatus(language);
      case OrderStatus.accepted:
        return AppLanguage.ar == language
            ? 'مقبول'
            : AppLanguage.en == language
            ? 'Accepted'
            : 'Acceptée';
      case OrderStatus.refused:
        return AppLanguage.ar == language
            ? 'مرفوض'
            : AppLanguage.en == language
            ? 'Rejected'
            : 'Refusée';
    }
  }

  Color get color {
    switch (this) {
      case OrderStatus.pending:
        return HomeLabColors.warning;
      case OrderStatus.accepted:
        return HomeLabColors.primary;
      case OrderStatus.refused:
        return HomeLabColors.danger;
    }
  }

  Color get backgroundColor {
    switch (this) {
      case OrderStatus.pending:
        return HomeLabColors.warningSurface;
      case OrderStatus.accepted:
        return HomeLabColors.primarySurface;
      case OrderStatus.refused:
        return HomeLabColors.dangerSurface;
    }
  }

  IconData get icon {
    switch (this) {
      case OrderStatus.pending:
        return Icons.access_time;
      case OrderStatus.accepted:
        return Icons.local_shipping_outlined;
      case OrderStatus.refused:
        return Icons.cancel_outlined;
    }
  }
}

const sampleDeliveryOrder = DeliveryOrder(
  id: 'ORD-001',
  labName: 'Central Medical Laboratory',
  labAddress: '45 Rue Didouche Mourad, Algiers',
  deliveryAddress: "12 Rue Ben M'hidi, Algiers",
  patientName: 'Ahmed Hassan',
  patientPhone: '+213 555 0101',
  note: 'Complete blood count results',
  statusTimestamp: '07/04/2026 22:13:18',
  status: OrderStatus.pending,
);